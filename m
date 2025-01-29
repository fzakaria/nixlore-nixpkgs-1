From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vboot_reference: use --replace-fail with substituteInPlace
Date: Wed, 29 Jan 2025 01:28:27 +0000
Message-ID: <377663.patch.3d24390579cf@nixpkgs.nixlore.dev>
In-Reply-To: <377663@nixpkgs.nixlore.dev>
References: <377663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377663/commits/3d24390579cf99a05ba84c012ad2feefb1f770db
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vb/vboot_reference/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vb/vboot_reference/package.nix b/pkgs/by-name/vb/vboot_reference/package.nix
index 73fe56651421..cbe094300214 100644
--- a/pkgs/by-name/vb/vboot_reference/package.nix
+++ b/pkgs/by-name/vb/vboot_reference/package.nix
@@ -31,13 +31,11 @@ stdenv.mkDerivation {
 
   postPatch = ''
     substituteInPlace Makefile \
-      --replace "ar qc" '${stdenv.cc.bintools.targetPrefix}ar qc'
+      --replace-fail "ar qc" '${stdenv.cc.bintools.targetPrefix}ar qc'
     # Drop flag unrecognized by GCC 9 (for e.g. aarch64-linux)
     substituteInPlace Makefile \
-      --replace "-Wno-unknown-warning" ""
-  '';
+      --replace-fail "-Wno-unknown-warning" ""
 
-  preBuild = ''
     patchShebangs scripts
   '';
 
