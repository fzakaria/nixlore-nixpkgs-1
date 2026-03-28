From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Sat, 28 Mar 2026 23:24:21 +0000
Message-ID: <416165.rc3005457711@nixpkgs.nixlore.dev>
In-Reply-To: <416165.rc2791738296@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.rc2791738296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r3005457711
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
> @@ -0,0 +1,546 @@
> [...]
> +
> +      configFile = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = "Path to config file (deprecated, use `settings` instead)";
> +      };
> +
> +      stateDir = mkOption {

I don't think there's a nixpkgs consensus on using bindmounts for service configuration yet (happy to be corrected though), and bindmounts currently aren't terribly ergonomic to set up, so I feel the current solution is a decent compromise.
