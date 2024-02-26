From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: Add LERC support
Date: Mon, 26 Feb 2024 20:02:24 +0000
Message-ID: <290556.rc1503225065@nixpkgs.nixlore.dev>
In-Reply-To: <290556.rc1502432036@nixpkgs.nixlore.dev>
References: <290556@nixpkgs.nixlore.dev> <290556.rc1502432036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290556#discussion_r1503225065
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -63,6 +64,7 @@ stdenv.mkDerivation rec {
>  
>    # TODO: opengl support (bogus configure detection)
>    propagatedBuildInputs = [
> +    lerc

With 

```
diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
index 1614748afcb1..e087e861a06b 100644
--- a/pkgs/development/libraries/libtiff/default.nix
+++ b/pkgs/development/libraries/libtiff/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook pkg-config sphinx ];

   # TODO: opengl support (bogus configure detection)
-  propagatedBuildInputs = [
+  buildInputs = [
     lerc
     libdeflate
     libjpeg
```

build of `libgeotiff` fails with

```
configure: error: cannot find zlib.h, bailing out
```
