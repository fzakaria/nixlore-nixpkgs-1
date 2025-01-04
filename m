From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] filezilla: remove code for macOS < 11
Date: Sat, 04 Jan 2025 22:10:52 +0000
Message-ID: <370995.patch.027d53c0e4bf@nixpkgs.nixlore.dev>
In-Reply-To: <370995@nixpkgs.nixlore.dev>
References: <370995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370995/commits/027d53c0e4bf4486c4267a5152f23c0679295fd9
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/ftp/filezilla/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/networking/ftp/filezilla/default.nix b/pkgs/applications/networking/ftp/filezilla/default.nix
index e8a1f90fbfa8..a6a0778eab31 100644
--- a/pkgs/applications/networking/ftp/filezilla/default.nix
+++ b/pkgs/applications/networking/ftp/filezilla/default.nix
@@ -52,10 +52,6 @@ stdenv.mkDerivation rec {
     xdg-utils
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ CoreServices Security ];
 
-  preBuild = lib.optionalString (stdenv.hostPlatform.isDarwin) ''
-    export MACOSX_DEPLOYMENT_TARGET=11.0
-  '';
-
   enableParallelBuilding = true;
 
   meta = with lib; {
