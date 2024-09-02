From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: use meta.badPlatforms instead of assert
Date: Mon, 02 Sep 2024 04:13:53 +0000
Message-ID: <338858.rc1740303906@nixpkgs.nixlore.dev>
In-Reply-To: <338858.rc1740271070@nixpkgs.nixlore.dev>
References: <338858@nixpkgs.nixlore.dev> <338858.rc1740271070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338858#discussion_r1740303906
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

Yeah, I’m not sure about a warning. `badPlatforms = lib.optionals (stdenv.targetPlatform.system == "aarch64-darwin") (lib.warn …)` would I guess produce failures just from an `availableOn` check. It might be impossible to get something truly nice here since the problem is that the `platforms` machinery fails to encode all the possible dimensions. `broken` is less strictly accurate than `badPlatforms`, but would avoid having to pick a value to conditionally mark as “bad”, and the error message may be less misleading merely by virtue of being more vague. `availableOn` doesn’t check `broken`, though, so… I’m not sure I have a better idea than the two we’ve already come up with. I’m not super knowledgable about cross in general, so it’s possible I’m missing something obvious. (I can’t really figure out why the example you gave fails with my suggestion, for instance!)
