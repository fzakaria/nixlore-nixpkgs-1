From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Mon, 11 Nov 2024 20:28:21 +0000
Message-ID: <355010.rc1837157820@nixpkgs.nixlore.dev>
In-Reply-To: <355010.rc1836055296@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.rc1836055296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1837157820
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -344,25 +344,33 @@ let
> [...]
> -      postgresql = postgresql.withJIT;
> -    } f;
> -    passthru.withoutJIT = postgresqlWithPackages {
> -      inherit buildEnv;
> -      postgresql = postgresql.withoutJIT;
> -    } f;
> +    passthru = {
> +      inherit extraPackages;

Looking at this snippet...
```nix
  postgresql = if cfg.extraPlugins == []
    then basePackage
    else basePackage.withPackages cfg.extraPlugins;
```
I think we can't use the same term. `postgresql.pkgs` is the full package set - and if we only pass `postgresql` as the package without any `extraPlugins`, we sure don't want to evaluate the hardening based on `postgresql.pkgs` - which includes **all** extensions, none of which are active.

So the name we set as passthru in `withPackages` **must** differ from the name used as passthru directly on the derivation.

> I don't believe pkgs is very descriptive at all. How about we normalize the module and the passthru attribute to extensions?

So, if we keep the package set of all theoretically available extensions at `<derivation>.pkgs`, then we could introduce the passthru on `withPackages` as `extensions`, agreed.

You are suggesting to change `extraPlugins` to `extensions`, correct? This would be a breaking change, but as long as we keep compat for now, I agree that `extensions` is much better than `extraPlugins`.
