From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit{,hub}: add tag argument
Date: Wed, 04 Dec 2024 17:15:03 +0000
Message-ID: <355973.rc1869971865@nixpkgs.nixlore.dev>
In-Reply-To: <355973.patch.e9a31f51468e@nixpkgs.nixlore.dev>
References: <355973@nixpkgs.nixlore.dev> <355973.patch.e9a31f51468e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355973#discussion_r1869971865
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -59,12 +62,30 @@ lib.makeOverridable (lib.fetchers.withNormalizedHash { } (
>  assert deepClone -> leaveDotGit;
>  assert nonConeMode -> (sparseCheckout != []);
>  
> +let
> +  revWithTag =
> +    let
> +      warningMsg = "fetchgit requires either `rev` xor `tag`.";

Copyediting: "either" / "or"; to use "xor", drop the "either". I'd write it like this:

```suggestion
      warningMsg = "fetchgit requires either `rev` or `tag` to be provided, not both.";
