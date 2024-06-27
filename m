From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-staging: refactor
Date: Thu, 27 Jun 2024 13:24:15 +0000
Message-ID: <322653.rc1657136259@nixpkgs.nixlore.dev>
In-Reply-To: <322653.patch.b6ca9759409a@nixpkgs.nixlore.dev>
References: <322653@nixpkgs.nixlore.dev> <322653.patch.b6ca9759409a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322653#discussion_r1657136259
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -89,29 +90,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # launchers that expect the binary to be named dosbox, but get out of the
> -    # way of vanilla dosbox if the user desires to install that as well.
>      mv $out/bin/dosbox $out/bin/dosbox-staging
>      makeWrapper $out/bin/dosbox-staging $out/bin/dosbox
>  
> -    # Create a symlink to dosbox manual instead of copying it
> -    pushd $out/share/man/man1/
> +    pushd $man/share/man/man1/

Thanks for doing this. Found the `$man` output at containers. So much wasted space.
