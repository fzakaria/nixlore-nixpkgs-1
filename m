From: "jakobkukla" <jakobkukla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Fri, 13 Feb 2026 18:36:09 +0000
Message-ID: <416165.rc2805560796@nixpkgs.nixlore.dev>
In-Reply-To: <416165.rc2791738296@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.rc2791738296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r2805560796
X-GitHub-Login: jakobkukla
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

I actually use the stateDir variables and I don't like that they are hardcoded most of the time. Say I wanted all my media related services to be in /var/lib/media. Then I can just backup this folder on its own and be done with it.

I get that bind-mounts will give you more freedom in this regard. But application state data should live in /var/lib and adding a bind mount as a user is easy. Changing a hardcoded stateDir on the other hand is quite ugly.
