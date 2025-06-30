From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.libcomps: remove overrideAttrs
Date: Mon, 30 Jun 2025 10:54:34 +0000
Message-ID: <421212.patch.8db295647f03@nixpkgs.nixlore.dev>
In-Reply-To: <421212@nixpkgs.nixlore.dev>
References: <421212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421212/commits/8db295647f038d8da5cc63b63b8e01af1e9e41f5
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d3262b216a4..65ab659eeb56 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7944,19 +7944,7 @@ self: super: with self; {
 
   libcloud = callPackage ../development/python-modules/libcloud { };
 
-  libcomps = lib.pipe pkgs.libcomps [
-    toPythonModule
-    (
-      p:
-      p.overrideAttrs (super: {
-        meta = super.meta // {
-          outputsToInstall = [ "py" ];
-        };
-      })
-    )
-    (p: p.override { python3 = python; })
-    (p: p.py)
-  ];
+  libcomps = toPythonModule (pkgs.libcomps.override { python3 = python; }).py;
 
   libcst = callPackage ../development/python-modules/libcst { };
 
