From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.libdnf: remove overrideAttrs
Date: Mon, 30 Jun 2025 10:54:35 +0000
Message-ID: <421212.patch.fd0c5dea80fa@nixpkgs.nixlore.dev>
In-Reply-To: <421212@nixpkgs.nixlore.dev>
References: <421212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421212/commits/fd0c5dea80fa56f390b19bd9e1f48ee670874e47
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 65ab659eeb56..660bd8d0b21f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7948,19 +7948,7 @@ self: super: with self; {
 
   libcst = callPackage ../development/python-modules/libcst { };
 
-  libdnf = lib.pipe pkgs.libdnf [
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
+  libdnf = toPythonModule (pkgs.libdnf.override { python3 = python; }).py;
 
   libevdev = callPackage ../development/python-modules/libevdev { };
 
