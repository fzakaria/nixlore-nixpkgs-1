From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] d3dmetal: init at 1.1
Date: Wed, 12 Jun 2024 04:03:59 +0000
Message-ID: <319212.patch.6c5d7f658a6a@nixpkgs.nixlore.dev>
In-Reply-To: <319212@nixpkgs.nixlore.dev>
References: <319212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319212/commits/6c5d7f658a6a0d19254253fedfb9675075de8889
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/d3/d3dmetal/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/d3/d3dmetal/package.nix

diff --git a/pkgs/by-name/d3/d3dmetal/package.nix b/pkgs/by-name/d3/d3dmetal/package.nix
new file mode 100644
index 000000000000..3ebe9090dc78
--- /dev/null
+++ b/pkgs/by-name/d3/d3dmetal/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  requireFile,
+  undmg,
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
+    cp -r lib/external "$out/lib"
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
