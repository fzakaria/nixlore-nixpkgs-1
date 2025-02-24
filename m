From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcdio: 2.1.0 -> 2.2.0
Date: Mon, 24 Feb 2025 23:39:26 +0000
Message-ID: <384619.rc1968578052@nixpkgs.nixlore.dev>
In-Reply-To: <384619.rc1967395867@nixpkgs.nixlore.dev>
References: <384619@nixpkgs.nixlore.dev> <384619.rc1967395867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384619#discussion_r1968578052
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcdio/default.nix b/pkgs/development/libraries/libcdio/default.nix
> @@ -14,29 +13,13 @@
> [...]
>    pname = "libcdio";
> -  version = "2.1.0";
> +  version = "2.2.0";
>  
>    src = fetchurl {
> -    url = "mirror://gnu/libcdio/libcdio-${version}.tar.bz2";
> -    sha256 = "0avi6apv5ydjy6b9c3z9a46rvp5i57qyr09vr7x4nndxkmcfjl45";
> +    url = "https://github.com/libcdio/libcdio/releases/download/${version}/${pname}-${version}.tar.bz2";

here is a git diff with the changes i added to make it work with fetchFromGitHub:

```diff
diff --git a/pkgs/development/libraries/libcdio/default.nix b/pkgs/development/libraries/libcdio/default.nix
index 29e8df673673..673f963805bc 100644
--- a/pkgs/development/libraries/libcdio/default.nix
+++ b/pkgs/development/libraries/libcdio/default.nix
@@ -1,7 +1,9 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoreconfHook,
+  texinfo,
   libcddb,
   pkg-config,
   ncurses,
@@ -15,18 +17,32 @@ stdenv.mkDerivation rec {
   pname = "libcdio";
   version = "2.2.0";
 
-  src = fetchurl {
-    url = "https://github.com/libcdio/libcdio/releases/download/${version}/${pname}-${version}.tar.bz2";
-    hash = "sha256-b4+99NGJz2Pyp6FUnFFs1yDHsiLHqq28kkom50WkhTk=";
+  src = fetchFromGitHub {
+    owner = "libcdio";
+    repo = "libcdio";
+    tag = version;
+    hash = "sha256-izjZk2kz9PkLm9+INUdl1e7jMz3nUsQKdplKI9Io+CM=";
   };
 
   postPatch = ''
     patchShebangs .
+    echo "
+    @set UPDATED 1 January 1970
+    @set UPDATED-MONTH January 1970
+    @set EDITION ${version}
+    @set VERSION ${version}
+    " > doc/version.texi
   '';
 
+  configureFlags = [
+    (lib.enableFeature true "maintainer-mode")
+  ];
+
   nativeBuildInputs = [
     pkg-config
     help2man
+    autoreconfHook
+    texinfo
   ];
   buildInputs =
     [

```
