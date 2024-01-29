From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 12:54:28 +0000
Message-ID: <283768.rc1469552798@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.3269f911ed30@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.3269f911ed30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469552798
X-GitHub-Login: SuperSandro2000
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

```suggestion
```
this cannot be readonly if you are supposed to set it to false or internal (aka hidden)
