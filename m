From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Wed, 14 May 2025 13:33:29 +0000
Message-ID: <404864.rc2088963570@nixpkgs.nixlore.dev>
In-Reply-To: <404864.rc2085256215@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.rc2085256215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2088963570
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -865,6 +865,9 @@ in
>          ++ lib.optionals (lib.versionAtLeast version "4.16") [
>            buildPackages.bison
>            buildPackages.flex
> +        ]
> +        ++ lib.optionals (lib.versionAtLeast version "5.10") [
> +          buildPackages.pahole

Since 5.18 (typo, will correct), pahole is an optional dependency for building a kernel config: https://cateee.net/lkddb/web-lkddb/PAHOLE_VERSION.html
