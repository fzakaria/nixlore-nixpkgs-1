From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] rPackages.HilbertVisGUI: fix build
Date: Mon, 27 May 2024 05:14:07 +0000
Message-ID: <315015.patch.987beab599b9@nixpkgs.nixlore.dev>
In-Reply-To: <315015@nixpkgs.nixlore.dev>
References: <315015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315015/commits/987beab599b903924bdf1d4e5b06ba42ea45b8d5
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Don't treat format warnings as errors
---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index eddf60b43c71..5be26714911d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1237,6 +1237,10 @@ let
       hardeningDisable = [ "format" ];
     });
 
+    HilbertVisGUI = old.HilbertVisGUI.overrideAttrs (attrs: {
+      hardeningDisable = [ "format" ];
+    });
+
     MANOR = old.MANOR.overrideAttrs (attrs: {
       hardeningDisable = [ "format" ];
     });
