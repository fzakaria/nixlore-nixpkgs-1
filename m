From: "Brian Brunner" <brian.brunner.bb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-hass-agent: init at 11.1.2
Date: Thu, 16 Jan 2025 03:57:17 +0000
Message-ID: <374215.patch.3fae2f4a2797@nixpkgs.nixlore.dev>
In-Reply-To: <374215@nixpkgs.nixlore.dev>
References: <374215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374215/commits/3fae2f4a2797481d67c42bd90edd9e10f1dc4389
X-GitHub-Login: Briaoeuidhtns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-hass-agent/package.nix | 115 ++++++++++++++++++++++
 1 file changed, 115 insertions(+)
 create mode 100644 pkgs/by-name/go/go-hass-agent/package.nix

diff --git a/pkgs/by-name/go/go-hass-agent/package.nix b/pkgs/by-name/go/go-hass-agent/package.nix
new file mode 100644
index 000000000000..0f92b7759c7d
--- /dev/null
+++ b/pkgs/by-name/go/go-hass-agent/package.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+  writeShellScriptBin,
+  pkg-config,
+  gcc,
+  glibc,
+  mage,
+  libglvnd,
+  xorg,
+}:
+buildGoModule rec {
+  pname = "go-hass-agent";
+  version = "11.1.2";
+
+  src = fetchFromGitHub {
+    owner = "joshuar";
+    repo = pname;
+    tag = "v11.1.2";
+    hash = "sha256-c2TldMY05Au4gwYiIDPi/gQuOHVnT+/0ycgGHKErZyA=";
+  };
+
+  vendorHash = "sha256-02sWRWWadZFMaLjJV181bAioNyuN7mG0ZzrkrTdUTqU=";
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeBuildInputs =
+    let
+      fakeGit = writeShellScriptBin "git" ''
+        if [[ $@ = "describe --tags --always --dirty" ]]; then
+            echo "v${version}"
+        elif [[ $@ = "rev-parse --short HEAD" ]]; then
+            echo ""
+        elif [[ $@ = "log --date=iso8601-strict -1 --pretty=%ct" ]]; then
+            echo "0"
+        else
+            >&2 echo "Unknown command: $@"
+            exit 1
+        fi
+      '';
+    in
+    [
+      pkg-config
+      gcc
+      mage
+      fakeGit
+    ];
+  buildInputs = [
+    libglvnd
+    glibc.static
+    xorg.libXrandr
+    xorg.libXinerama
+    xorg.libXcursor
+    xorg.libXi
+    xorg.libXxf86vm
+  ];
+
+  CFLAGS = "-I${glibc.dev}/include";
+  LDFLAGS = "-L${glibc}/lib";
+
+  desktopItems = [ "assets/go-hass-agent.desktop" ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    export HOME=$(mktemp -d)
+    mage -d build/magefiles -w . build:full
+
+    runHook postBuild
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    mage -d build/magefiles -w . tests:test
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -DT dist/go-hass-agent-$(go env GOARCH) $out/bin/go-hass-agent
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Home Assistant native app for desktop/laptop devices";
+    mainProgram = "go-hass-agent";
+    longDescription = ''
+      Go Hass Agent is an application to expose sensors, controls, and events
+      from a device to Home Assistant. You can think of it as something similar
+      to the Home Assistant companion app for mobile devices, but for your
+      desktop, server, Raspberry Pi, Arduino, toaster, whatever. If it can run
+      Go and Linux, it can run Go Hass Agent!
+
+      Out of the box, Go Hass Agent will report lots of details about the system
+      it is running on. You can extend it with additional sensors and controls
+      by hooking it up to MQTT. You can extend it even further with your own
+      custom sensors and controls with scripts/programs.
+
+      You can then use these sensors, controls, or events in any automations and
+      dashboards, just like the companion app or any other “thing” you've added
+      into Home Assistant.
+    '';
+    license = lib.licenses.mit;
+    homepage = "https://github.com/joshuar/go-hass-agent";
+    changelog = "https://github.com/joshuar/go-hass-agent/blob/v${version}/CHANGELOG.md";
+    maintainers = [ lib.maintainers.briaoeuidhtns ];
+    platforms = lib.platforms.linux;
+  };
+}
