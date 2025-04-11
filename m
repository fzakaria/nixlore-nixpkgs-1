From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] wget2: update deprecated `substituteInPlace --replace`
Date: Fri, 11 Apr 2025 05:13:41 +0000
Message-ID: <397868.patch.cfcdc634df59@nixpkgs.nixlore.dev>
In-Reply-To: <397868@nixpkgs.nixlore.dev>
References: <397868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397868/commits/cfcdc634df5924a5ac48fd12d41d300e6a0114a8
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the warning introduced in
e07a2fab7f065c3fa084027f07dcf8cafbd19394
---
 pkgs/by-name/wg/wget2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wg/wget2/package.nix b/pkgs/by-name/wg/wget2/package.nix
index 07f3a999ee6c..de2845da6aa8 100644
--- a/pkgs/by-name/wg/wget2/package.nix
+++ b/pkgs/by-name/wg/wget2/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   # wget2_noinstall contains forbidden reference to /build/
   postPatch = ''
     substituteInPlace src/Makefile.am \
-      --replace "bin_PROGRAMS = wget2 wget2_noinstall" "bin_PROGRAMS = wget2"
+      --replace-fail "bin_PROGRAMS = wget2 wget2_noinstall" "bin_PROGRAMS = wget2"
   '';
 
   strictDeps = true;
