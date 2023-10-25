From: "Samuel-Martineau" <Samuel-Martineau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/virtualisation/nixos-containers: add systemCallFilter option, remove null checks
Date: Wed, 25 Oct 2023 18:54:37 +0000
Message-ID: <263222.rc1372194149@nixpkgs.nixlore.dev>
In-Reply-To: <263222.rc1372186640@nixpkgs.nixlore.dev>
References: <263222@nixpkgs.nixlore.dev> <263222.rc1372186640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263222#discussion_r1372194149
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -545,6 +549,16 @@ in
> [...]
>              };
>  
> +            systemCallFilter = mkOption {
> +              type = types.listOf types.str;
> +              default = [];
> +              example = [ "add_key" "keyctl" "bpf" ];
> +              description = lib.mdDoc ''
> +                Set the system call filter for the container.  See the

Let me fix it for both
