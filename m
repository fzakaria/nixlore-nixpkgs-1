From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: use meta.badPlatforms instead of assert
Date: Mon, 02 Sep 2024 13:09:59 +0000
Message-ID: <338858.rc1740904732@nixpkgs.nixlore.dev>
In-Reply-To: <338858.rc1740271070@nixpkgs.nixlore.dev>
References: <338858@nixpkgs.nixlore.dev> <338858.rc1740271070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338858#discussion_r1740904732
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -156,6 +155,9 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.gpl3Plus;
>  
>      platforms = with lib.platforms; linux ++ cygwin ++ freebsd ++ darwin;
> +    # upstream does not support targeting aarch64-darwin;
> +    # see https://inbox.sourceware.org/gdb/3185c3b8-8a91-4beb-a5d5-9db6afb93713@Spark/
> +    badPlatforms = lib.optionals (stdenv.targetPlatform.system == "aarch64-darwin") meta.platforms;

I think this is fine as it is, in lieu of a `meta` that actually understands cross. If someone else can think of something better than that could be handled in a follow‐up. Thanks for handling the fix!
