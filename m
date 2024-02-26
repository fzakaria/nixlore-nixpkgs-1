From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: Add LERC support
Date: Mon, 26 Feb 2024 20:07:43 +0000
Message-ID: <290556.rc1503232555@nixpkgs.nixlore.dev>
In-Reply-To: <290556.rc1502432036@nixpkgs.nixlore.dev>
References: <290556@nixpkgs.nixlore.dev> <290556.rc1502432036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290556#discussion_r1503232555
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

If I add `zlib` in to libgeotiff `nativeBuildInputs`

```
diff --git a/pkgs/development/libraries/libgeotiff/default.nix b/pkgs/development/libraries/libgeotiff/default.nix
index 9b160e6b29e8..bf2d6a42dbc3 100644
--- a/pkgs/development/libraries/libgeotiff/default.nix
+++ b/pkgs/development/libraries/libgeotiff/default.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    zlib
   ];

   buildInputs = [ libtiff proj ];
```

build of `libgeotiff` will finish successfully.

@alyssais  Looks like confirmation of negative impact of `propagatedBuildInputs` in `libtiff` which we should fix.
