From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Sun, 25 May 2025 12:04:58 +0000
Message-ID: <404864.rc2106180447@nixpkgs.nixlore.dev>
In-Reply-To: <404864.patch.4850c580ab5b@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.patch.4850c580ab5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2106180447
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -884,5 +892,28 @@ in
> [...]
> +  # Merge two kernel configs
> +  mergeConfigs =
> +    {
> +      src,
> +      name ? "merged.config",
> +      version ? (builtins.parseDrvName src.name).version,
> +      a,
> +      b,

IMO it would either make more sense to take two positional arguments, or ideally a list that could contain more than two.
