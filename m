From: "e042" <e042@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/kutt: init module
Date: Sun, 08 Jun 2025 18:58:24 +0000
Message-ID: <415055.rc2134799200@nixpkgs.nixlore.dev>
In-Reply-To: <415055.rc2134768039@nixpkgs.nixlore.dev>
References: <415055@nixpkgs.nixlore.dev> <415055.rc2134768039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415055#discussion_r2134799200
X-GitHub-Login: e042
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kutt.nix b/nixos/modules/services/web-apps/kutt.nix
> @@ -0,0 +1,203 @@
> [...]
> +    users.groups.${cfg.group} = { };
> +
> +    services.kutt.settings = with lib; {
> +      PORT = mkDefault "3000";
> +      SITE_NAME = mkDefault "Kutt";
> +      DEFAULT_DOMAIN = mkDefault "kutt.example.org";
> +      LINK_LENGTH = mkDefault "6";
> +    };

Please excuse me if I'm mistaken, but as I understand it, the data from settings is passed to the application via environment variables, and there are more possible settings than those declared by default. If we use submodules, is it possible to set variables that are not explicitly defined?
