From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Mon, 07 Jul 2025 15:17:38 +0000
Message-ID: <416165.rc2190382921@nixpkgs.nixlore.dev>
In-Reply-To: <416165.rc2190155976@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.rc2190155976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r2190382921
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
> @@ -0,0 +1,609 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    warnings =
> +      if cfg.configFile != null then
> +        [
> +          ''
> +            `sabnzbd.configFile` is deprecated, consider using `sabnzbd.settings` instead.
> +            If you have values set in `sabnzbd.settings` set, they will be ignored.

I tried to avoid having an assertion that would break existing configs. I originally tried to have a deprecation warning if `configFile` was used, and an assertion that at least one of the two options was unused, but I couldn't get the latter to work, since with the default options in `settings` it appears to be always populated.
