From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] freecad: link doc path
Date: Thu, 22 May 2025 01:48:52 +0000
Message-ID: <409606.patch.c67102f54a04@nixpkgs.nixlore.dev>
In-Reply-To: <409606@nixpkgs.nixlore.dev>
References: <409606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409606/commits/c67102f54a04d6feaf4feeb1ee4c3e430a1017b2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`freecad` expects doc to exist in `$out/share/doc`,
or else the `About FreeCAD` menu complains:

```
10:49:34  QTextBrowser: No document for file:////nix/store/fspwhlqvj876sw05292780clfsphx1zj-freecad-1.0.0/share/doc/FreeCAD//ThirdPartyLibraries.html
```

(cherry picked from commit 1b8c739322e5fa4cd38133db978b4b6fcae3a4bc)
---
 pkgs/by-name/fr/freecad/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index c31e52cdd9f4..8f7c0e80556d 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -205,6 +205,7 @@ freecad-utils.makeCustomizable (
 
     postFixup = ''
       mv $out/share/doc $out
+      ln -s $out/doc $out/share/doc
       ln -s $out/bin/FreeCAD $out/bin/freecad
       ln -s $out/bin/FreeCADCmd $out/bin/freecadcmd
     '';
