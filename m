From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pixelpwnr-server: init at unstable-2024-03-13
Date: Sun, 26 May 2024 14:53:52 +0000
Message-ID: <314867.patch.ce20ec33f37d@nixpkgs.nixlore.dev>
In-Reply-To: <314867@nixpkgs.nixlore.dev>
References: <314867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314867/commits/ce20ec33f37dce87d8f324090eb65678a657dc20
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixelpwnr-server/package.nix | 35 ++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pi/pixelpwnr-server/package.nix

diff --git a/pkgs/by-name/pi/pixelpwnr-server/package.nix b/pkgs/by-name/pi/pixelpwnr-server/package.nix
new file mode 100644
index 000000000000..a70a7167680e
--- /dev/null
+++ b/pkgs/by-name/pi/pixelpwnr-server/package.nix
@@ -0,0 +1,35 @@
+{ lib, stdenv, rustPlatform, fetchFromGitHub, cmake, freetype, libX11
+, libXcursor, libXrandr, libXi, libGL, pkg-config }:
+
+rustPlatform.buildRustPackage {
+  pname = "pixelpwnr-server";
+  version = "unstable-2024-03-13";
+
+  src = fetchFromGitHub {
+    owner = "timvisee";
+    repo = "pixelpwnr-server";
+    rev = "4abc3e0ef92f6444a8f7b67cb36367a304217bd7";
+    hash = "sha256-RakDcxDIov+HCaxJ5Tx62aFIt+1NhdJ+J164lc4ptrI=";
+  };
+
+  cargoHash = "sha256-N3NXXIX5kzEmKTDpNzJgnSqJWNctupjm69mGYVteKIU=";
+
+  nativeBuildInputs = [ cmake pkg-config ];
+
+  buildInputs = [ freetype libX11 libXcursor libXrandr libXi ];
+
+  postFixup = lib.optionalString stdenv.targetPlatform.isElf ''
+    patchelf $out/bin/pixelpwnr-server --add-needed libGL.so --add-rpath ${
+      lib.makeLibraryPath [ libGL ]
+    }
+  '';
+
+  meta = with lib; {
+    homepage = "https://timvisee.com/projects/pixelpwnr-server";
+    description =
+      "Blazingly fast GPU accelerated pixelflut server written in Rust";
+    license = licenses.gpl3;
+    mainProgram = "pixelpwnr-server";
+  };
+}
+
