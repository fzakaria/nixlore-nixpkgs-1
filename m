From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] postgresql: add bonjourSupport option
Date: Tue, 03 Dec 2024 12:15:17 +0000
Message-ID: <361434.patch.4aa1cda21f5a@nixpkgs.nixlore.dev>
In-Reply-To: <361434@nixpkgs.nixlore.dev>
References: <361434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361434/commits/4aa1cda21f5a82e96f4a18d9c8c423b13ad3a3d6
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 5b90c2206327..5904cd93fc75 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -45,6 +45,9 @@ let
       , stdenvNoCC
       , testers
 
+      # bonjour
+      , bonjourSupport ? false
+
       # GSSAPI
       , gssSupport ? with stdenv.hostPlatform; !isWindows && !isStatic
       , libkrb5
@@ -211,7 +214,8 @@ let
       ++ lib.optionals ldapSupport [ "--with-ldap" ]
       ++ lib.optionals tclSupport [ "--with-tcl" ]
       ++ lib.optionals selinuxSupport [ "--with-selinux" ]
-      ++ lib.optionals nlsSupport [ "--enable-nls" ];
+      ++ lib.optionals nlsSupport [ "--enable-nls" ]
+      ++ lib.optionals bonjourSupport [ "--with-bonjour" ];
 
     patches = [
       (if atLeast "16" then ./patches/relative-to-symlinks-16+.patch else ./patches/relative-to-symlinks.patch)
