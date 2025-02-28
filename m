From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] postgresql: fix tclSupport with strictDeps
Date: Fri, 28 Feb 2025 18:12:55 +0000
Message-ID: <385859.patch.2888972b4f11@nixpkgs.nixlore.dev>
In-Reply-To: <385859@nixpkgs.nixlore.dev>
References: <385859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385859/commits/2888972b4f11eeb5f3d0d54a002c65709baf6d55
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't find tcl anymore ever since we enabled strictDeps. Need to do the
same as for perl and python.
---
 pkgs/servers/sql/postgresql/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index cd6a877db188..8b7accabccd8 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -216,7 +216,6 @@ let
         ++ lib.optionals pamSupport [ linux-pam ]
         ++ lib.optionals perlSupport [ perl ]
         ++ lib.optionals ldapSupport [ openldap ]
-        ++ lib.optionals tclSupport [ tcl ]
         ++ lib.optionals selinuxSupport [ libselinux ]
         ++ lib.optionals nlsSupport [ gettext ];
 
@@ -256,7 +255,8 @@ let
             + (if stdenv'.cc.isClang then " -flto" else " -fmerge-constants -Wl,--gc-sections");
         }
         // lib.optionalAttrs perlSupport { PERL = lib.getExe perl; }
-        // lib.optionalAttrs pythonSupport { PYTHON = lib.getExe python3; };
+        // lib.optionalAttrs pythonSupport { PYTHON = lib.getExe python3; }
+        // lib.optionalAttrs tclSupport { TCLSH = "${lib.getBin tcl}/bin/tclsh"; };
 
       configureFlags =
         let
