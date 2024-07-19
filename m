From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add options for graceful node shutdown and kubelet config
Date: Fri, 19 Jul 2024 15:56:53 +0000
Message-ID: <328385.rc1684577522@nixpkgs.nixlore.dev>
In-Reply-To: <328385.patch.c58c1e8f55f4@nixpkgs.nixlore.dev>
References: <328385@nixpkgs.nixlore.dev> <328385.patch.c58c1e8f55f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328385#discussion_r1684577522
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/default.nix b/nixos/tests/k3s/default.nix
> @@ -17,4 +17,7 @@ in
>    ) allK3s;
>    single-node = lib.mapAttrs (_: k3s: import ./single-node.nix { inherit system pkgs k3s; }) allK3s;
>    multi-node = lib.mapAttrs (_: k3s: import ./multi-node.nix { inherit system pkgs k3s; }) allK3s;
> +  kubelet-config = lib.mapAttrs (

I'd prefer keeping alphabetical order. And yes, `single-node` is at wrong order. Feel free to fix that too.
