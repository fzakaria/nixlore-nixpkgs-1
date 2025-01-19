From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl.pkgs.stumpwm: use overrideLispAttrs not overrideAttrs
Date: Sun, 19 Jan 2025 23:03:43 +0000
Message-ID: <375184.patch.359726d99ac7@nixpkgs.nixlore.dev>
In-Reply-To: <375184@nixpkgs.nixlore.dev>
References: <375184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375184/commits/359726d99ac7b9300a1df7b59ac15d7199d3d00e
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows further overrideLispAttrs use on the result
---
 pkgs/development/lisp-modules/packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index efb3e221fe05..04aa25f3ca07 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -190,7 +190,7 @@ let
     lispLibs = super.mathkit.lispLibs ++ [ super.sb-cga ];
   };
 
-  stumpwm = super.stumpwm.overrideAttrs {
+  stumpwm = super.stumpwm.overrideLispAttrs {
     inherit (pkgs.stumpwm) src version;
     meta = {
       inherit (pkgs.stumpwm.meta) description license homepage;
