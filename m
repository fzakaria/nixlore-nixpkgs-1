From: "Robert Glossop" <robgssp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] <lisp>.buildASDFSystem: allow overloading wrapLisp defaults
Date: Thu, 04 Jan 2024 09:29:09 +0000
Message-ID: <278664.patch.c7175be6a5b0@nixpkgs.nixlore.dev>
In-Reply-To: <278664@nixpkgs.nixlore.dev>
References: <278664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278664/commits/c7175be6a5b07e98aa8654d2ce778b86db08c77c
X-GitHub-Login: robgssp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to allow a system build with buildASDFSystem to override the
default flags set by wrapLisp (e.g. compile with sbcl --script).
---
 pkgs/development/lisp-modules/nix-cl.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/lisp-modules/nix-cl.nix b/pkgs/development/lisp-modules/nix-cl.nix
index 3f45f58110e9..a7265b4f7bf6 100644
--- a/pkgs/development/lisp-modules/nix-cl.nix
+++ b/pkgs/development/lisp-modules/nix-cl.nix
@@ -306,7 +306,7 @@ let
           inherit pkg faslExt program flags asdf;
           inherit packageOverrides;
         };
-      buildASDFSystem = args: build-asdf-system (args // spec);
+      buildASDFSystem = args: build-asdf-system (spec // args);
     in pkg // {
       inherit pkgs withPackages withOverrides buildASDFSystem;
     };
