From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 1.6.6 -> 1.6.4, build from source
Date: Fri, 05 Jul 2024 16:36:14 +0000
Message-ID: <318525.rc1666986550@nixpkgs.nixlore.dev>
In-Reply-To: <318525.rc1635950197@nixpkgs.nixlore.dev>
References: <318525@nixpkgs.nixlore.dev> <318525.rc1635950197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318525#discussion_r1666986550
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge/package.nix b/pkgs/by-name/cl/clash-verge/package.nix
> @@ -1,66 +1,116 @@
> [...]
> +    substituteInPlace $cargoDepsCopy/tauri-utils-*/src/platform.rs \
> +       --replace-fail "\"/usr" "\"$out"
> +
> +    # empty files as placeholders
> +    mkdir ./{sidecar,resources}
> +    touch sidecar/clash-meta-{,alpha-}x86_64-unknown-linux-gnu
> +    touch resources/geo{ip,site}.dat
> +    touch resources/Country.mmdb

I thought the core should be handled by the module instead of hardcoding here.
