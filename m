From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages: Include all apps
Date: Fri, 05 Sep 2025 08:53:10 +0000
Message-ID: <418955.rc2324506191@nixpkgs.nixlore.dev>
In-Reply-To: <418955.patch.3022e42e1aed@nixpkgs.nixlore.dev>
References: <418955@nixpkgs.nixlore.dev> <418955.patch.3022e42e1aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418955#discussion_r2324506191
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
> @@ -26,7 +26,11 @@ applyPatches (
> [...]
>        meta =
>          {
> -          license = lib.licenses.${license};
> +          license =
> +            if (builtins.isString license) then
> +              lib.licenses.${license}
> +            else
> +              map (license: lib.licenses.${license}) license;

I guess it'd make sense to explicitly check for a list then and throw a slightly more meaningful error if `license` is something else.
