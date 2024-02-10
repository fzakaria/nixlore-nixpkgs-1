From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.d3dmetal: init at 1.1
Date: Sat, 10 Feb 2024 00:09:52 +0000
Message-ID: <287618.patch.83d788ae12ec@nixpkgs.nixlore.dev>
In-Reply-To: <287618@nixpkgs.nixlore.dev>
References: <287618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287618/commits/83d788ae12ec6978eae74baff76236aa27da8a9f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/d3dmetal/default.nix | 41 ++++++++++++++++++++
 pkgs/top-level/darwin-packages.nix           |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/d3dmetal/default.nix

diff --git a/pkgs/os-specific/darwin/d3dmetal/default.nix b/pkgs/os-specific/darwin/d3dmetal/default.nix
new file mode 100644
index 000000000000..db619ef8aa99
--- /dev/null
+++ b/pkgs/os-specific/darwin/d3dmetal/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenvNoCC
+, requireFile
+, undmg
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "d3dmetal";
+  version = "1.1";
+
+  src = requireFile {
+    name = "Game_Porting_Toolkit_${finalAttrs.version}.dmg";
+    hash = "sha256-KoZRjX/OicMEJmZUp2EH05Wpp1VyJQlrc6g0iTSCt/E=";
+    url = "https://developer.apple.com/download/all/?q=game%20porting%20toolkit";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ undmg ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p "$out/lib/wine/x86_64-"{unix,windows}
+
+    cp -r lib/external "$out/lib"
+
+    for dll_so in atidxx64 d3d9 d3d10 d3d11 d3d12 dxgi; do
+      ln -s "$out/lib/external/libd3dshared.dylib" "$out/lib/wine/x86_64-unix/$dll_so.so"
+    done
+    cp -r lib/wine/x86_64-windows "$out/lib/wine"
+  '';
+
+  meta = with lib; {
+    description = "The D3D Metal component of Apple’s Gaming Porting Toolkit for use with Wine.";
+    license = licenses.unfree;
+    maintainers = [ maintainers.reckenrode ];
+    platforms = [ "x86_64-darwin" ];
+  };
+})
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 73943fb3b8a3..96fe07beb25a 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -129,6 +129,8 @@ impure-cmds // appleSourcePackages // chooseLibs // {
   # TODO(@connorbaker): See https://github.com/NixOS/nixpkgs/issues/229389.
   cf-private = self.apple_sdk.frameworks.CoreFoundation;
 
+  d3dmetal = callPackage ../os-specific/darwin/d3dmetal { };
+
   DarwinTools = callPackage ../os-specific/darwin/DarwinTools { };
 
   darwin-stubs = callPackage ../os-specific/darwin/darwin-stubs { };
