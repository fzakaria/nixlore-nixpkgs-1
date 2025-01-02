From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zfs-replicate: patch path to lz4 binary
Date: Thu, 02 Jan 2025 14:30:24 +0000
Message-ID: <370241.rc1900934327@nixpkgs.nixlore.dev>
In-Reply-To: <370241.rc1900921063@nixpkgs.nixlore.dev>
References: <370241@nixpkgs.nixlore.dev> <370241.rc1900921063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370241#discussion_r1900934327
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zf/zfs-replicate/package.nix b/pkgs/by-name/zf/zfs-replicate/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    hash = "sha256-VajMSoFZ4SQXpuF1Lo6S9IhxvspCfUwpNw5zg16uA3M=";
> +  };
> +
> +  # For compression to work, both local and remote systems must have lz4 installed.
> +  # This hard codes the path to the lz4 when running it on the local system.
> +  postPatch = ''
> +    substituteInPlace zfs/replicate/compress/command.py \
> +      --replace-fail '("/usr/bin/env - lz4' '("${lib.getExe lz4}'

> Did you confirm this only changes the local invocation? I can't recall but could see this being the same string for both local and remote.

The difference is subtle indeed. I deliberately included the opening parenthesis in the substitution string. Like so, it only matches the first (local system) command and not the second (remote system) one.
