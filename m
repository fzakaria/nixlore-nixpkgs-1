From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] healthchecks: preserve `packageOverrides` for `python3` in the `<pkg>.override` interface
Date: Sun, 04 May 2025 23:15:01 +0000
Message-ID: <404227.rc2072736682@nixpkgs.nixlore.dev>
In-Reply-To: <404227.patch.4e4eac35aeca@nixpkgs.nixlore.dev>
References: <404227@nixpkgs.nixlore.dev> <404227.patch.4e4eac35aeca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404227#discussion_r2072736682
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/healthchecks/package.nix b/pkgs/by-name/he/healthchecks/package.nix
> @@ -6,12 +6,14 @@
> [...]
> -  py = python3.override {
> +  py = python3.override (previous: {
>      self = py;
> -    packageOverrides = final: prev: {
> -      django = prev.django_5;
> -    };
> -  };
> +    packageOverrides = lib.composeExtensions previous.packageOverrides or (_: _: { }) (

I know this doesn't make a difference due to [operator precedence](https://nix.dev/manual/nix/2.24/language/operators), but I think it'd be clearer to read as
```suggestion
    packageOverrides = lib.composeExtensions (previous.packageOverrides or (_: _: { })) (
```
