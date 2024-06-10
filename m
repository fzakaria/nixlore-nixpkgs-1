From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/machinectl: add workaround for nix-build
Date: Mon, 10 Jun 2024 05:43:23 +0000
Message-ID: <318449.rc1632609541@nixpkgs.nixlore.dev>
In-Reply-To: <318449.rc1632384608@nixpkgs.nixlore.dev>
References: <318449@nixpkgs.nixlore.dev> <318449.rc1632384608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318449#discussion_r1632609541
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix
> @@ -121,6 +134,17 @@ in
> [...]
> 
> +    # Test systemd-nspawn configured unified cgroup delegation
> +    # see also:
> +    # https://github.com/systemd/systemd/blob/main/docs/CGROUP_DELEGATION.md#three-different-tree-setups-
> +    machine.succeed('systemd-run --pty --wait -M ${containerName} /run/current-system/sw/bin/stat --format="%T" --file-system /sys/fs/cgroup > fstype')
> +    machine.succeed('test $(tr -d "\\r" < fstype) = cgroup2fs')
> +
> +    # Test systemd-nspawn setups nix complient build environment

thanks, updated my commit with your proposal
