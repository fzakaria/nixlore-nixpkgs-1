From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Wed, 27 Mar 2024 11:28:17 +0000
Message-ID: <286140.rc1540930293@nixpkgs.nixlore.dev>
In-Reply-To: <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1540930293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -541,6 +544,28 @@ in
> [...]
> +      default = null;
> +      example = "b23d9f80c4494c00b632f2f6448aaa72";
> +      type = types.nullOr (types.strMatching "[[:xdigit:]]{32}");
> +      description = lib.mdDoc ''
> +        The [128-bit machine ID](https://www.freedesktop.org/software/systemd/man/latest/machine-id.html)
> +        of the machine, formatted as 32 hexadecimal characters.
> +
> +        You should try to make this ID unique among your machines.

I think this is a strong requirement and should use must.
