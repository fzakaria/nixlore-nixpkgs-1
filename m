From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcap: fix and enable strictDeps
Date: Mon, 20 Jan 2025 07:21:01 +0000
Message-ID: <375261.patch.70dfdded90a1@nixpkgs.nixlore.dev>
In-Reply-To: <375261@nixpkgs.nixlore.dev>
References: <375261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375261/commits/70dfdded90a139c68530ba2d15af5aacde9e0361
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcap/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dc/dcap/package.nix b/pkgs/by-name/dc/dcap/package.nix
index ad9697885c8f..1a1014d8e88b 100644
--- a/pkgs/by-name/dc/dcap/package.nix
+++ b/pkgs/by-name/dc/dcap/package.nix
@@ -30,14 +30,16 @@ stdenv.mkDerivation rec {
     libxcrypt
   ];
 
+  strictDeps = true;
+
   preConfigure = ''
-    patchShebangs bootstrap.sh
+    patchShebangs --build bootstrap.sh
     ./bootstrap.sh
   '';
 
   doCheck = true;
 
-  nativeCheckInputs = [ cunit ];
+  checkInputs = [ cunit ];
 
   outputs = [
     "bin"
