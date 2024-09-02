From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: use meta.badPlatforms instead of assert
Date: Mon, 02 Sep 2024 05:19:12 +0000
Message-ID: <338858.rc1740336183@nixpkgs.nixlore.dev>
In-Reply-To: <338858.rc1740271070@nixpkgs.nixlore.dev>
References: <338858@nixpkgs.nixlore.dev> <338858.rc1740271070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338858#discussion_r1740336183
X-GitHub-Login: Feyorsh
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

Whenever the `gdb` package gets evaluated, platforms in `meta` will be checked against `stdenv.hostPlatform`, and `stdenv.hostPlatform == stdenv.hostPlatform`: life is good.
https://github.com/NixOS/nixpkgs/blob/40222c1c96c73fdb47070417a5ae34ffb314ad35/pkgs/stdenv/generic/check-meta.nix#L104-L105

But `lib.availableOn` can take any `system` as an argument, which does not necessarily have to be `stdenv.hostPlatform` (although I can't imagine *why* you would want them to be different). Semantically, if `targetPlatform.system == "aarch64-darwin"`, _there is no good `hostPlatform`_ to build `gdb` on: they would all fail.

Maybe `meta.broken` would be less confusing to end users, even though nothing is technically broken (unless a lack of support is considered broken). Either way, I think they would have to consult nixpkgs source to see why evaluation fails. I don't have enough nixpkgs experience to determine what would be best for package maintainers and users, so I'll defer to your judgement.
