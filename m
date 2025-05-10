From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwax: install default importers
Date: Sat, 10 May 2025 21:30:19 +0000
Message-ID: <405985.rc2083293649@nixpkgs.nixlore.dev>
In-Reply-To: <405985.rc2083292505@nixpkgs.nixlore.dev>
References: <405985@nixpkgs.nixlore.dev> <405985.rc2083292505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405985#discussion_r2083293649
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwax/package.nix b/pkgs/by-name/xw/xwax/package.nix
> @@ -32,6 +32,11 @@ stdenv.mkDerivation (finalAttrs: {
>      # therefore we patch interface.c to also look up in the dejavu_fonts nix store path
>      substituteInPlace interface.c \
>        --replace-fail "/usr/X11R6/lib/X11/fonts/TTF" "${dejavu_fonts.outPath}/share/fonts/truetype/"
> +
> +    # make paths to executed binaries hermetic:
> +    substituteInPlace import \
> +      --replace-fail "exec cdparanoia" "exec ${lib.getBin cdparanoia}/bin/cdparanoia" \
> +      --replace-fail "exec ffmpeg" "exec ${lib.getBin ffmpeg}/bin/ffmpeg"

Sounds good. Changed to:

```diff
--- a/pkgs/by-name/xw/xwax/package.nix
+++ b/pkgs/by-name/xw/xwax/package.nix
@@ -35,8 +35,8 @@ stdenv.mkDerivation (finalAttrs: {

     # make paths to executed binaries hermetic:
     substituteInPlace import \
-      --replace-fail "exec cdparanoia" "exec ${lib.getBin cdparanoia}/bin/cdparanoia" \
-      --replace-fail "exec ffmpeg" "exec ${lib.getBin ffmpeg}/bin/ffmpeg"
+      --replace-fail "exec cdparanoia" "exec ${lib.getExe cdparanoia}" \
+      --replace-fail "exec ffmpeg" "exec ${lib.getExe ffmpeg}"
   '';

   buildInputs = [
```
