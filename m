From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Tue, 16 Sep 2025 13:25:53 +0000
Message-ID: <398587.rc2352510088@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2348889451@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2348889451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2352510088
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/default.nix b/nixos/modules/services/networking/firewalld/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  options.services.firewalld = {
> +    enable = lib.mkEnableOption "FirewallD";
> +    package = lib.mkPackageOption pkgs "firewalld" { };
> +    packages = lib.mkOption {
> +      type = lib.types.listOf lib.types.package;
> +      description = "Packages providing firewalld zones and other files.";
> +    };

I agree, it would benefit from an `example` and a clearer `description`.

However I'll note that the current description is very similar to [`systemd.packages`](https://search.nixos.org/options?channel=unstable&show=systemd.packages), so we shouldn't block this PR by bikeshedding it too much:

> Packages providing systemd units and hooks.

...if you feel strongly about improving these descriptions, and the author would rather be consistent with the `systemd.packages` description for now, then a separate PR improving them may be best.

Also: looking closer it seems it is missing a `default`; is that intentional, because we define it as `[cfg.package]` below? I assume you've done it this way because you want user-definitions to be merged with your definition, however I still wonder if a matching `defaultText` would be useful to document the initial value: `defaultText = lib.literalExpression "[ config.${opts.package} ]"` ?
