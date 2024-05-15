From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Wed, 15 May 2024 01:50:04 +0000
Message-ID: <309064.rc1600844805@nixpkgs.nixlore.dev>
In-Reply-To: <309064.rc1595249685@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.rc1595249685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1600844805
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2664,7 +2664,21 @@ with pkgs;
> [...]
>    };
>  
> -  duckstation = qt6Packages.callPackage ../applications/emulators/duckstation { };
> +  duckstation = callPackage ../by-name/du/duckstation/package.nix {
> +    shaderc = shaderc.overrideAttrs (old: {
> +      patches = (old.patches or [ ]) ++ [
> +        (fetchpatch {
> +          url = "file://${duckstation.src}/scripts/shaderc-changes.patch";

> The only technical consideration I will stand upon, is to not put so many details in `all-packages.nix`, and avoid editing it as much as possible (only removing lines is OK of course).

I do not like to edit `all-packages` too.
Indeed when I was doing tree-wide migration Infinisil theemself told me to stop.

However there is almost no other way to override inputs.
Many of the ideas were rejected in the [RFC 140 itself](https://github.com/NixOS/rfcs/blob/f15c1cf8a73013d32092148147abaaddbf1b5e75/rfcs/0140-simple-package-paths.md?plain=1#L357)

> I feel you prefer misunderstanding me, instead of acknowledge the subtleties I am trying to layout for you, to help you with your PR.

I am trying to see your point, but I feel that hiding the modifications over shaderc is not correct.
I will try another idea.
