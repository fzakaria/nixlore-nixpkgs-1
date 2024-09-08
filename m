From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vfkit: init at 0.5.1
Date: Sun, 08 Sep 2024 15:14:30 +0000
Message-ID: <340536.patch.a730b5bf0548@nixpkgs.nixlore.dev>
In-Reply-To: <340536@nixpkgs.nixlore.dev>
References: <340536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340536/commits/a730b5bf054867faa3e5de5fcff602c3518946e5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5beec28db8d7f54798de14ee61d6e3df85d28986)
---
 pkgs/by-name/vf/vfkit/package.nix | 42 +++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/vf/vfkit/package.nix

diff --git a/pkgs/by-name/vf/vfkit/package.nix b/pkgs/by-name/vf/vfkit/package.nix
new file mode 100644
index 000000000000..f51995d02c59
--- /dev/null
+++ b/pkgs/by-name/vf/vfkit/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchurl,
+  stdenvNoCC,
+  testers,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "vfkit";
+  version = "0.5.1";
+
+  src = fetchurl {
+    url = "https://github.com/crc-org/vfkit/releases/download/v${finalAttrs.version}/vfkit";
+    hash = "sha256-at+KsvsKO359d4VUvcSuio2ej5hM6//U4Mj/jqXwhEc=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 $src $out/bin/vfkit
+
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion { package = finalAttrs.finalPackage; };
+  };
+
+  meta = {
+    description = "Simple command line tool to start VMs through the macOS Virtualization framework";
+    homepage = "https://github.com/crc-org/vfkit";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sarcasticadmin ];
+    platforms = lib.platforms.darwin;
+    # Source build will be possible after darwin SDK 12.0 bump
+    # https://github.com/NixOS/nixpkgs/pull/229210
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "vfkit";
+  };
+})
