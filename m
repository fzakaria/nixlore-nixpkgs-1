From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Thu, 06 Feb 2025 05:56:46 +0000
Message-ID: <379754.rc1944143240@nixpkgs.nixlore.dev>
In-Reply-To: <379754.patch.37d08685e8d2@nixpkgs.nixlore.dev>
References: <379754@nixpkgs.nixlore.dev> <379754.patch.37d08685e8d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379754#discussion_r1944143240
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -263,6 +263,19 @@ in
> [...]
> +    assertions = [
> +      {
> +        assertion = builtins.match "[0-9]{2}\\.[0-9]{2}" config.system.stateVersion != null;
> +        message = ''
> +          ${config.system.stateVersion} is an invalid value for `system.stateVersion`; it must be in the format `YY.MM`, which corresponds to a prior release of NixOS.
> +
> +          If you want to switch releases or switch to unstable, you should change your channel and/or flake input URLs only.
> +          *DO NOT* touch the `system.stateVersion` option, as it will not help you upgrade.

Nit but since backticks aren't used for anything in terminals, I would like to suggest using `' '` instead. Looks a little more coherent imho.
