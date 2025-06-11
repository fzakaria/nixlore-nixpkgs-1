From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove Perl-based switch-to-configuration
Date: Wed, 11 Jun 2025 15:57:26 +0000
Message-ID: <414882.rc2140551187@nixpkgs.nixlore.dev>
In-Reply-To: <414882.rc2139952426@nixpkgs.nixlore.dev>
References: <414882@nixpkgs.nixlore.dev> <414882.rc2139952426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414882#discussion_r2140551187
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
> @@ -5,101 +5,47 @@
> [...]
> -      description = ''
> -        Whether to include the capability to switch configurations.
> +  imports = [
> +    (lib.mkRemovedOptionModule [ "system" "switch" "enableNg" ] ''
> +      This option enabled the usage of switch-to-configuration-ng, which is now
> +      the only switch-to-configuration implementation. This option can be
> +      removed from configuration.
> +    '')

Makes sense, changed wording and included note to open issues for remaining problems
