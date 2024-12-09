From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oci-containers: consolidate capabilities interface
Date: Mon, 09 Dec 2024 16:43:47 +0000
Message-ID: <363574.rc1876326575@nixpkgs.nixlore.dev>
In-Reply-To: <363574.patch.72505cb8b28b@nixpkgs.nixlore.dev>
References: <363574@nixpkgs.nixlore.dev> <363574.patch.72505cb8b28b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363574#discussion_r1876326575
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -295,28 +295,19 @@ let
> [...]
> -          type = with types; lazyAttrsOf (nullOr bool);
> -          default = { };
> -          description = ''
> -            Capabilities to drop from container
> +            Capabilities to configure for the container.
> +            When set to true, capability is added to the container.
> +            When set to false, capability is dropped from the container.
> +            When null default runtime settings apply.

```suggestion
            When null, default runtime settings apply.
```
