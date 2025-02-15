From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] tinyssh: correct installation path
Date: Sat, 15 Feb 2025 19:53:17 +0000
Message-ID: <382402.patch.78fc3ac69446@nixpkgs.nixlore.dev>
In-Reply-To: <382402@nixpkgs.nixlore.dev>
References: <382402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382402/commits/78fc3ac69446f584c924e7b84b8b6d4ff104894a
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With version 20241201 the Makefile was completely re‐written so that the
previous path configuration through the conf-bin and conf-man files
would not have any effect. The binaries and man pages would be installed
with a default prefix of /usr/local.

The installation prefix is now supplied through a PREFIX make variable.
---
 pkgs/by-name/ti/tinyssh/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/ti/tinyssh/package.nix b/pkgs/by-name/ti/tinyssh/package.nix
index 0b5f8c56a5de..f0d0b8141b6b 100644
--- a/pkgs/by-name/ti/tinyssh/package.nix
+++ b/pkgs/by-name/ti/tinyssh/package.nix
@@ -16,14 +16,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bcQDKDpd7HFnmJAyqcO+BQMGV1pCHuS+OhFPJSOMInI=";
   };
 
-  preConfigure = ''
-    echo /bin       > conf-bin
-    echo /share/man > conf-man
-  '';
-
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-function-declaration";
 
-  DESTDIR = placeholder "out";
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
 
   passthru.updateScript = nix-update-script { };
 
