From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/kutt: init module
Date: Sun, 08 Jun 2025 20:44:54 +0000
Message-ID: <415055.rc2134822761@nixpkgs.nixlore.dev>
In-Reply-To: <415055.rc2134768039@nixpkgs.nixlore.dev>
References: <415055@nixpkgs.nixlore.dev> <415055.rc2134768039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415055#discussion_r2134822761
X-GitHub-Login: pluiedev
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

Yes - you just have to make sure to set the `freeformType` to be something like `attrsOf str`. (In reality I think the env vars should be allowed to be other types too like `int` or `bool`)
