From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xbar: init at 2.1.7-beta
Date: Thu, 29 Feb 2024 09:17:22 +0000
Message-ID: <292297.patch.35017c9abd60@nixpkgs.nixlore.dev>
In-Reply-To: <292297@nixpkgs.nixlore.dev>
References: <292297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292297/commits/35017c9abd601cea6ef5aa9877f9d3b11e14f571
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/xbar/default.nix | 48 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/xbar/default.nix

diff --git a/pkgs/os-specific/darwin/xbar/default.nix b/pkgs/os-specific/darwin/xbar/default.nix
new file mode 100644
index 000000000000..d29dbd604300
--- /dev/null
+++ b/pkgs/os-specific/darwin/xbar/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, undmg
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "xbar";
+  version = "2.1.7-beta";
+
+  src = fetchurl {
+    name = "xbar.v${finalAttrs.version}.dmg";
+    url = "https://github.com/matryer/xbar/releases/download/v${finalAttrs.version}/xbar.v${finalAttrs.version}.dmg";
+    hash = "sha256-Cn6nxA5NTi7M4NrjycN3PUWd31r4Z0T3DES5+ZAbxz8=";
+  };
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = "xbar.app";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications/${finalAttrs.sourceRoot}"
+    cp -R . "$out/Applications/${finalAttrs.sourceRoot}"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Put anything in your macOS menu bar";
+    longDescription = ''
+      Bartender is an award-winning app for macOS that superpowers your menu bar, giving you total control over your menu bar items, what's displayed, and when, with menu bar items only showing when you need them.
+      Bartender improves your workflow with quick reveal, search, custom hotkeys and triggers, and lots more.
+    '';
+    homepage = "https://xbarapp.com";
+    changelog = "https://github.com/matryer/xbar/releases/tag/v${finalAttrs.version}";
+    license = with licenses; [ mit ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ afh ];
+    platforms = [ "aarch64-darwin" "x86_64-darwin" ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3eb23f160f6d..a2ef81de2ab5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14703,6 +14703,8 @@ with pkgs;
 
   xbanish = callPackage ../tools/X11/xbanish { };
 
+  xbar = callPackage ../os-specific/darwin/xbar { };
+
   xbrightness = callPackage ../tools/X11/xbrightness { };
 
   xdg-launch = callPackage ../applications/misc/xdg-launch { };
