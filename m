From: "Leon Riesebos" <28567817+lriesebos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openfortivpn-webview: init at 1.2.0
Date: Sun, 07 Apr 2024 19:21:03 +0000
Message-ID: <302409.patch.a45a079bbc27@nixpkgs.nixlore.dev>
In-Reply-To: <302409@nixpkgs.nixlore.dev>
References: <302409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302409/commits/a45a079bbc278cd6579f553db1fbadc7a59e9474
X-GitHub-Login: lriesebos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release version v1.2.0-electron

Added the new `--trusted-cert` option to bypass certificate errors.

Signed-off-by: Leon Riesebos <28567817+lriesebos@users.noreply.github.com>
---
 .../op/openfortivpn-webview/package.nix       | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/op/openfortivpn-webview/package.nix

diff --git a/pkgs/by-name/op/openfortivpn-webview/package.nix b/pkgs/by-name/op/openfortivpn-webview/package.nix
new file mode 100644
index 000000000000..e0887c17d80d
--- /dev/null
+++ b/pkgs/by-name/op/openfortivpn-webview/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  electron,
+}:
+
+let
+  version = "1.2.0";
+in
+buildNpmPackage {
+  pname = "openfortivpn-webview";
+  inherit version;
+  src =
+    (fetchFromGitHub {
+      owner = "gm-vm";
+      repo = "openfortivpn-webview";
+      rev = "v${version}-electron";
+      hash = "sha256-HheqDjlWxHJS0+OEhRTwANs9dyz3lhhCmWh+YH4itOk=";
+    })
+    + "/openfortivpn-webview-electron";
+
+  installPhase = ''
+    runHook preInstall
+    npmInstallHook
+    makeWrapper ${lib.getExe electron} $out/bin/openfortivpn-webview --add-flags $out/lib/node_modules/openfortivpn-webview
+    runHook postInstall
+  '';
+
+  npmDepsHash = "sha256-Vf8R0+RXHlXwPOnPENw8ooxIXT3kSppQmB2yk5TWEwg=";
+  dontNpmBuild = true;
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  meta = {
+    description = "Application to perform the SAML single sing-on and easily retrieve the SVPNCOOKIE needed by openfortivpn";
+    homepage = "https://github.com/gm-vm/openfortivpn-webview";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lriesebos ];
+    platforms = with lib.platforms; linux ++ darwin;
+    mainProgram = "openfortivpn-webview";
+  };
+}
