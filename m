From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Mon, 21 Oct 2024 03:32:40 +0000
Message-ID: <332296.rc1808057489@nixpkgs.nixlore.dev>
In-Reply-To: <332296.rc1807984581@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.rc1807984581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r1808057489
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,216 @@
> [...]
> +      };
> +    };
> +
> +    web = {
> +      enable = lib.mkEnableOption "enable the web interface";
> +      listenAddress = lib.mkOption {
> +        type = lib.types.str;
> +        default = "";

It defaults to `in6addr_any`, I can set the default to `::` to anchor on that behavior
