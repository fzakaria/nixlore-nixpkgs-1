From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Sat, 15 Jun 2024 20:30:38 +0000
Message-ID: <311811.rc1641440854@nixpkgs.nixlore.dev>
In-Reply-To: <311811.rc1632397470@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.rc1632397470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1641440854
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -176,6 +178,18 @@ stdenv.mkDerivation rec {
>      rm -r "$out/share"
>    '';
>  
> +  passthru = {} // optionalAttrs (singleBinary != false) {
> +    # everything in the single binary gets the same verdict, so we
> +    # override _that case_ with verdicts from separate binaries.
> +    #
> +    # binlore only spots exec in runcon on some platforms (i.e., not

I've made this change in my local copy and it'll go up on next push.
