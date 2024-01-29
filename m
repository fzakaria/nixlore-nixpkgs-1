From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 14:42:57 +0000
Message-ID: <283768.rc1469695601@nixpkgs.nixlore.dev>
In-Reply-To: <283768.rc1469552798@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.rc1469552798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469695601
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netclient.nix b/nixos/modules/services/networking/netmaker/netclient.nix
> @@ -0,0 +1,76 @@
> [...]
> +        Verbosity level of Netclient logging.
> +      '';
> +    };
> +
> +    firewall.trusted = lib.mkOption {
> +      type = with lib.types; bool;
> +      internal = true;
> +      readOnly = true;

right, I initially made is as non-configurable, but doesn't make sense anymore
