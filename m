From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 1.6.6 -> 1.6.4, build from source
Date: Wed, 12 Jun 2024 07:22:08 +0000
Message-ID: <318525.rc1635950197@nixpkgs.nixlore.dev>
In-Reply-To: <318525.patch.e7a879399b5f@nixpkgs.nixlore.dev>
References: <318525@nixpkgs.nixlore.dev> <318525.patch.e7a879399b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318525#discussion_r1635950197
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

Instead of putting stubs here, I thought it's better to remove sidecar and resources from the config.

```
sed -i -e '/externalBin/d' -e '/resources/d' tauri.conf.json
```

And I thought it's better to not use sidecar at all. It's designed for binary distribution and in nixpkgs it would be better if the user can choose the core easily.

```
    substituteInPlace src/core/core.rs \
      --replace-fail 'new_sidecar(clash_core)?' 'new(clash_core)'
```

so that we don't need to put the clash core in `bin`. It will be found from the path.
