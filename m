From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: stricter dependencies for rootless containers with sdnotify=healthy
Date: Sun, 27 Apr 2025 06:47:39 +0000
Message-ID: <394039.rc2062450976@nixpkgs.nixlore.dev>
In-Reply-To: <394039.patch.344ee0cf075b@nixpkgs.nixlore.dev>
References: <394039@nixpkgs.nixlore.dev> <394039.patch.344ee0cf075b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394039#discussion_r2062450976
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -452,8 +453,15 @@ let
>            "network-online.target"
>          ]
>          ++ dependsOn
> -        ++ lib.optional dependOnLingerService "linger-users.service";
> -      requires = dependsOn;
> +        ++ lib.optional dependOnLingerService "linger-users.service"

```suggestion
        ++ lib.optionals dependOnLingerService [ "linger-users.service" ]
```
