From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6Packages.qgpgme: mark broken on Darwin
Date: Mon, 19 May 2025 06:03:50 +0000
Message-ID: <408608.patch.d6cd75ce6e9a@nixpkgs.nixlore.dev>
In-Reply-To: <408608@nixpkgs.nixlore.dev>
References: <408608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408608/commits/d6cd75ce6e9a0cdaf38076c604cbfbdcb99acf76
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 58a92a258b332c18cb3bc83c9e087e547584f0e3)
---
 pkgs/development/libraries/gpgme/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
index a4dccb593338..25f4e6bce303 100644
--- a/pkgs/development/libraries/gpgme/default.nix
+++ b/pkgs/development/libraries/gpgme/default.nix
@@ -104,6 +104,8 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
+    # fatal error: 'QtCore/qcompare.h' file not found
+    broken = qtbase != null && stdenv.hostPlatform.isDarwin;
     homepage = "https://gnupg.org/software/gpgme/index.html";
     changelog = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=gpgme.git;f=NEWS;hb=gpgme-${version}";
     description = "Library for making GnuPG easier to use";
