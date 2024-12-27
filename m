From: "milas" <milas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Fri, 27 Dec 2024 16:39:52 +0000
Message-ID: <332296.rc1898614472@nixpkgs.nixlore.dev>
In-Reply-To: <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r1898614472
X-GitHub-Login: milas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,234 @@
> [...]
> +      };
> +    };
> +
> +    web = {
> +      enable = lib.mkEnableOption "the web interface";
> +      listenAddress = lib.mkOption {
> +        type = lib.types.str;
> +        default = "::";

Similarly, I think the web interface should default to a local IP, i.e. `127.0.0.1`.
