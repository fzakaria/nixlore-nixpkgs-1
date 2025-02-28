From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] postgresql: use lib.getExe
Date: Fri, 28 Feb 2025 18:12:50 +0000
Message-ID: <385859.patch.5dff1a074f10@nixpkgs.nixlore.dev>
In-Reply-To: <385859@nixpkgs.nixlore.dev>
References: <385859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385859/commits/5dff1a074f1073704ab4c875035bc8bf3ded6662
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 0d4d55db65da..93a5b24aea76 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -254,7 +254,7 @@ let
         CFLAGS =
           "-fdata-sections -ffunction-sections"
           + (if stdenv'.cc.isClang then " -flto" else " -fmerge-constants -Wl,--gc-sections");
-      } // lib.optionalAttrs pythonSupport { PYTHON = "${python3}/bin/python"; };
+      } // lib.optionalAttrs pythonSupport { PYTHON = lib.getExe python3; };
 
       configureFlags =
         let
