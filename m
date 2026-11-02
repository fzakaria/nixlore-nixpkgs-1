From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t3code: use nixpkgs Chromium for browser previews
Date: Mon, 02 Nov 2026 17:58:42 +0000
Message-ID: <582335.patch.e65cffc5391b@nixpkgs.nixlore.dev>
In-Reply-To: <582335@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335/commits/e65cffc5391bd40bc59cfeacda7fc973a1c64388
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The browser that T3 Code downloads at runtime has an FHS interpreter
and cannot launch on NixOS without nix-ld or manual patching. Use the
source-built chromium package instead, so browser security updates do
not depend on T3 Code releases or a separate binary pin.

The unwrapped package reads T3CODE_BROWSER_PATH and
T3CODE_BROWSER_APPARMOR_PATH at runtime and keeps the upstream lookup
when they are not set. The wrapper sets them from the browser argument,
which is chromium on x86_64-linux and aarch64-linux and null elsewhere.
A different browser, or no browser, does not rebuild the unwrapped
package.

Rendering and the setup diagnostics use the same executable, so setup
ignores stale cached downloads. The AppArmor profile matches the
canonical browser executable, and its name includes that store path.
Thus an upstream cache-only profile, or a profile for an older store
path, cannot make setup skip registration.

Add a NixOS VM test for the wrapped package: setup with an empty and a
stale cache, and rendering as a normal user with the sandbox enabled.

Closes: #582297
Assisted-by: Codex (gpt-6.1-sol)
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/t3/t3code/browser-test.nix | 51 +++++++++++++++++++++++++
 pkgs/by-name/t3/t3code/package.nix      | 35 ++++++++++++++++-
 pkgs/by-name/t3/t3code/unwrapped.nix    | 19 +++++++++
 3 files changed, 103 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/t3/t3code/browser-test.nix

diff --git a/pkgs/by-name/t3/t3code/browser-test.nix b/pkgs/by-name/t3/t3code/browser-test.nix
new file mode 100644
index 000000000000..f53369513f97
--- /dev/null
+++ b/pkgs/by-name/t3/t3code/browser-test.nix
@@ -0,0 +1,51 @@
+{
+  browser,
+  lib,
+  t3code,
+  testers,
+  writeShellScript,
+}:
+let
+  staleBrowser = writeShellScript "stale-t3code-browser" ''
+    touch /tmp/stale-browser-executed
+    echo 'error while loading shared libraries: libstale-browser.so' >&2
+    exit 127
+  '';
+in
+testers.runNixOSTest {
+  name = "t3code-browser";
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [ t3code ];
+      users.users.browser.isNormalUser = true;
+      fonts.fontconfig.enable = true;
+      fonts.packages = [ pkgs.dejavu_fonts ];
+    };
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+
+    with subtest("setup recognizes the browser with an empty cache"):
+        output = machine.succeed("runuser -u browser -- t3 browser setup")
+        assert "This host is ready for T3's browser." in output
+
+    with subtest("setup ignores stale downloaded browsers"):
+        machine.succeed(
+            "install -D -m755 ${staleBrowser} "
+            "/home/browser/.t3/tools/chrome-headless-shell/linux64/old/chrome-headless-shell"
+        )
+        output = machine.succeed("runuser -u browser -- t3 browser setup")
+        assert "This host is ready for T3's browser." in output
+        machine.fail("test -e /tmp/stale-browser-executed")
+
+    with subtest("the browser renders with its sandbox enabled"):
+        output = machine.succeed(
+            "runuser -u browser -- timeout 30s ${lib.getExe browser} "
+            "--headless=new --disable-gpu --screenshot=/tmp/browser.png --dump-dom "
+            "'data:text/html,<h1>t3code-browser-ok</h1>'"
+        )
+        assert "t3code-browser-ok" in output
+        machine.succeed("test -s /tmp/browser.png")
+  '';
+}
diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index 2391b3c2f315..d15e8b77066b 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -1,12 +1,24 @@
 {
   lib,
+  stdenv,
   callPackage,
+  chromium,
   cloudflared,
   symlinkJoin,
   makeBinaryWrapper,
   enableAzureDevOps ? false,
   azure-cli,
   azure-cli-extensions,
+  browser ?
+    if
+      lib.elem stdenv.hostPlatform.system [
+        "x86_64-linux"
+        "aarch64-linux"
+      ]
+    then
+      chromium
+    else
+      null,
   enableBitbucket ? false,
   bitbucket-cli,
   enableClaude ? false,
@@ -34,6 +46,10 @@
 }:
 
 let
+  withBrowser = browser != null;
+  browserAppArmorPath =
+    if browser ? browser then "${browser.browser}/libexec/chromium/chromium" else lib.getExe browser;
+
   runtimePackages =
     lib.optionals enableAzureDevOps [
       (azure-cli.withExtensions [ azure-cli-extensions.azure-devops ])
@@ -77,10 +93,18 @@ let
       "--set-default"
       "T3CODE_RESOURCE_MONITOR_PATH"
       (lib.getExe t3code-resource-monitor)
+    ]
+    ++ lib.optionals withBrowser [
+      "--set-default"
+      "T3CODE_BROWSER_PATH"
+      (lib.getExe browser)
+      "--set-default"
+      "T3CODE_BROWSER_APPARMOR_PATH"
+      browserAppArmorPath
     ];
 
 in
-symlinkJoin {
+symlinkJoin (finalAttrs: {
   pname = "t3code";
   inherit (t3code-unwrapped) version;
   __structuredAttrs = true;
@@ -100,6 +124,13 @@ symlinkJoin {
     unwrapped = t3code-unwrapped;
     resourceMonitor = t3code-resource-monitor;
   }
+  // lib.optionalAttrs withBrowser {
+    inherit browser;
+    tests.browser = callPackage ./browser-test.nix {
+      inherit browser;
+      t3code = finalAttrs.finalPackage;
+    };
+  }
   // t3code-unwrapped.passthru;
 
   meta = {
@@ -115,4 +146,4 @@ symlinkJoin {
       platforms
       ;
   };
-}
+})
diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 2c083c7fbc8f..f330a26d2b52 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -62,6 +62,25 @@ stdenv.mkDerivation (
       mkdir -p .generated/third-party-licenses/spdx/v3.28.0
       cp ${spdx-license-list-data.json}/json/details/*.json \
         .generated/third-party-licenses/spdx/v3.28.0
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace apps/server/src/preview/PreviewBrowser.ts \
+        --replace-fail 'const executable = path.join(installRoot, release.version, executableName);' \
+                       'const executable = process.env.T3CODE_BROWSER_PATH || path.join(installRoot, release.version, executableName);'
+
+      substituteInPlace apps/server/src/preview/PreviewBrowserHost.ts \
+        --replace-fail 'export const APPARMOR_PROFILE_PATH = "/etc/apparmor.d/t3-chrome-headless-shell";' \
+                       'const nixBrowserAppArmorPath = process.env.T3CODE_BROWSER_APPARMOR_PATH;
+      const nixBrowserProfileName = nixBrowserAppArmorPath ? `t3-nix-''${nixBrowserAppArmorPath.split("/")[3]}` : "t3-chrome-headless-shell";
+      export const APPARMOR_PROFILE_PATH = `/etc/apparmor.d/''${nixBrowserProfileName}`;' \
+        --replace-fail 'profile t3-chrome-headless-shell /**/tools/chrome-headless-shell/*/*/chrome-headless-shell flags=(unconfined) {' \
+                       'profile ''${nixBrowserProfileName} ''${nixBrowserAppArmorPath ?? "/**/tools/chrome-headless-shell/*/*/chrome-headless-shell"} flags=(unconfined) {' \
+        --replace-fail 'include if exists <local/t3-chrome-headless-shell>' \
+                       'include if exists <local/''${nixBrowserProfileName}>'
+
+      substituteInPlace apps/server/src/cli/browser.ts \
+        --replace-fail 'const browser = yield* installedBrowser(baseDirPath);' \
+                       'const browser = env.T3CODE_BROWSER_PATH ? Option.some(env.T3CODE_BROWSER_PATH) : yield* installedBrowser(baseDirPath);'
     '';
 
     nativeBuildInputs = [
