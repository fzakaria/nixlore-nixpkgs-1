From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Wed, 11 Feb 2026 07:07:15 +0000
Message-ID: <416165.rc2791738296@nixpkgs.nixlore.dev>
In-Reply-To: <416165.patch.e962dc508fd2@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.patch.e962dc508fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r2791738296
X-GitHub-Login: bjornfor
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

I think we (users) should use bind mounts instead of having stateDir options in NixOS.
