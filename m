From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: init at 2.60.1
Date: Tue, 24 Sep 2024 13:16:46 +0000
Message-ID: <314934.c2371248229@nixpkgs.nixlore.dev>
In-Reply-To: <314934@nixpkgs.nixlore.dev>
References: <314934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314934#issuecomment-2371248229
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CryoMyst OMG you are right.. How did we miss this...

@Daholli Please update this to version 2.60.0, that fixes the issue and makes Pyfa run without issue. 

Here is the diff for it:
```diff
diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
index a7d15364ad09..f0a645c1d0e9 100644
--- a/pkgs/by-name/py/pyfa/package.nix
+++ b/pkgs/by-name/py/pyfa/package.nix
@@ -5,11 +5,11 @@
 }:
 let
   pname = "pyfa";
-  version = "2.59.2";
+  version = "2.60.0";
   src = fetchurl {
     url = "https://github.com/pyfa-org/Pyfa/releases/download/v${version}/pyfa-v${version}-linux.AppImage";
     name = "pyfa-${version}";
-    sha256 = "sha256-XCLW5K6CoYZwvBXmet5rzNGL9IXdL20RUiv7G1PsqnI=";
+    sha256 = "sha256-bPInlYtsHtLk3AkF8Bf9CgJUAX7zRvdb6qO11MzF3eE=";
   };
   appimageContents = appimageTools.extractType1 { inherit pname version src; };
 in
@@ -24,11 +24,6 @@ appimageTools.wrapType1 {
     cp -r ${appimageContents}/pyfa.png $out/share
   '';
 
-  extraPkgs =
-    pkgs: with pkgs; [
-      webkitgtk_4_1
-    ];
-
   meta = with lib; {
     description = "Python fitting assistant, cross-platform fitting tool for EVE Online";
     homepage = "https://github.com/pyfa-org/Pyfa";

```
