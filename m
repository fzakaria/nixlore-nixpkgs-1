From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: enable by default
Date: Wed, 11 Jun 2025 09:35:52 +0000
Message-ID: <415640.rc2139673476@nixpkgs.nixlore.dev>
In-Reply-To: <415640.patch.9806c0cd3e6e@nixpkgs.nixlore.dev>
References: <415640@nixpkgs.nixlore.dev> <415640.patch.9806c0cd3e6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415640#discussion_r2139673476
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -330,6 +331,15 @@ in
> [...]
>  
> +    warnings = lib.optional (!config.system.disableInstallerTools && !config.system.rebuild.enableNg) ''
> +      The Bash implementation of nixos-rebuild will be deprecated
> +      and removed in the 26.05 release of NixOS. Please migrate to the
> +      newer implementation by removing `system.rebuild.enableNg = false`
> +      from your configuration. If you are unable to migrate due to any
> +      issues with the new implementation, please create an issue and tag
> +      the maintainers of `nixos-rebuild-ng`.

I'm not sure if there's guidance written down on this either way,[^1] but note that warnings don't benefit from markdown rendering.

I believe we usually avoid line-wrapping in warning/assertion text, or rather make the line-wrapping explicitly reflect how you want the warning to be printed to stderr.

Not blocking the PR, just a small titbit of info.

[^1]: If there is guidance, I'd be interested in seeing it, if there isn't then where should it be added?
