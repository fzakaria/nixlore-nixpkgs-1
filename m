From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python311Packages.hepmc3: fix build"
Date: Mon, 11 Dec 2023 07:03:36 +0000
Message-ID: <273489.patch.08206e188bd7@nixpkgs.nixlore.dev>
In-Reply-To: <273489@nixpkgs.nixlore.dev>
References: <273489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273489/commits/08206e188bd72c03ddba6d9b693b03f462a68b5d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d63d6cb660f13c1551adce0d0cec6cb15309b3db.
It was included in update from 6c4543551fcb6f5ef4b9664a93ffb.
---
 pkgs/applications/science/misc/root/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index 5426e169b092..cfe18b1450df 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -122,12 +122,6 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./sw_vers.patch
-  ] ++ lib.optionals (python.pkgs.pythonAtLeast "3.11") [
-    # Fix build against Python 3.11
-    (fetchpatch {
-      url = "https://github.com/root-project/root/commit/484deb056dacf768aba4954073b41105c431bffc.patch";
-      hash = "sha256-4qur2e3SxMIPgOg4IjlvuULR2BObuP7xdvs+LmNT2/s=";
-    })
   ];
 
   # Fix build against vanilla LLVM 9
