From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Tue, 17 Sep 2024 21:37:42 +0000
Message-ID: <324911.rc1764049374@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1764004850@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1764004850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1764049374
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -7,148 +7,290 @@
> [...]
>  
> -with lib;
> -
>  let
>    cfg = config.virtualisation.xen;
> +
> +  xenBootBuilderPath = "${
> +    pkgs.writeShellApplication {

We need [runtime dependencies](https://github.com/NixOS/nixpkgs/blob/980aedf79550805cd1b046309e88b53ab3e70049/nixos/modules/virtualisation/xen-dom0.nix#L16-L32). (`jq` and friends) Only `writeShellApplication` can automagically call dependencies into a script without resorting to stuff like `nix-shell` as an interpreter. We also need to [pass Nix definitions as variables outside the script](https://github.com/NixOS/nixpkgs/blob/980aedf79550805cd1b046309e88b53ab3e70049/nixos/modules/virtualisation/xen-dom0.nix#L34-L36), as this is preferred over using `${expr}` inside an inline script.
