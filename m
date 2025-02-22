From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: support rootless containers & healthchecks
Date: Sat, 22 Feb 2025 23:18:52 +0000
Message-ID: <368565.rc1966622961@nixpkgs.nixlore.dev>
In-Reply-To: <368565.patch.7d443d378b07@nixpkgs.nixlore.dev>
References: <368565@nixpkgs.nixlore.dev> <368565.patch.7d443d378b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368565#discussion_r1966622961
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -280,6 +284,43 @@ let
> [...]
> +                  default = "conmon";
> +                  type = types.enum [
> +                    "conmon"
> +                    "healthy"
> +                    "container"
> +                  ];
> +                  description = ''
> +                    The way how `podman` should notify systemd that the unit is ready. There are

Small suggestion to improve clarity:

```suggestion
                    Determines how `podman` should notify systemd that the unit is ready. There are
```
