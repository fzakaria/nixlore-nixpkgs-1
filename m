From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: extend k3s module
Date: Wed, 08 May 2024 07:28:45 +0000
Message-ID: <275180.rc1593523051@nixpkgs.nixlore.dev>
In-Reply-To: <275180.rc1592661519@nixpkgs.nixlore.dev>
References: <275180@nixpkgs.nixlore.dev> <275180.rc1592661519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275180#discussion_r1593523051
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/default.nix b/nixos/tests/k3s/default.nix
> @@ -10,4 +10,6 @@ in
>    single-node = lib.mapAttrs (_: k3s: import ./single-node.nix { inherit system pkgs k3s; }) allK3s;
>    # Run a multi-node k3s cluster and verify pod networking works across nodes
>    multi-node = lib.mapAttrs (_: k3s: import ./multi-node.nix { inherit system pkgs k3s; }) allK3s;
> +  # Test wether container images are imported and auto deploying manifests work
> +  auto-depoly = lib.mapAttrs (_: k3s: import ./auto-deploy.nix { inherit system pkgs k3s; }) allK3s;

Thanks, I fixed the typo and rebased.
