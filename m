From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "python3Packages.pygobject3: propagate gobject-introspection"
Date: Thu, 02 May 2024 10:18:47 +0000
Message-ID: <308488.patch.033908bbadf9@nixpkgs.nixlore.dev>
In-Reply-To: <308488@nixpkgs.nixlore.dev>
References: <308488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308488/commits/033908bbadf9176453989f957dbf305641c55f8d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will be fixed less invasively in next commit.

This reverts commit dd897ede49954633e34ae9ec694ab7be361993d2.
---
 pkgs/development/python-modules/pygobject/3.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
index f1dff5b24e31..c80d7a6dda56 100644
--- a/pkgs/development/python-modules/pygobject/3.nix
+++ b/pkgs/development/python-modules/pygobject/3.nix
@@ -50,7 +50,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     pycairo
-    gobject-introspection # e.g. try building: python3Packages.urwid python3Packages.pydbus
   ];
 
   mesonFlags = [
