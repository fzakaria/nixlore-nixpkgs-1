From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gg-jj: init at 0.23.0
Date: Sun, 01 Dec 2024 02:56:18 +0000
Message-ID: <360354.rc1864713286@nixpkgs.nixlore.dev>
In-Reply-To: <360354.patch.65350680a0b8@nixpkgs.nixlore.dev>
References: <360354@nixpkgs.nixlore.dev> <360354.patch.65350680a0b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360354#discussion_r1864713286
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gg/gg-jj/package.nix b/pkgs/by-name/gg/gg-jj/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +      yq
> +      moreutils
> +    ];
> +
> +    # Work around https://github.com/rust-lang/cargo/issues/10801
> +    # See https://discourse.nixos.org/t/rust-tauri-v2-error-no-matching-package-found/56751/4
> +    preBuild = ''
> +      tomlq -t '.dependencies.tauri.features += ["native-tls"]' Cargo.toml | sponge Cargo.toml

```suggestion
      tomlq -it '.dependencies.tauri.features += ["native-tls"]' Cargo.toml
```
Pretty sure `yq` can do this in place, unlike jq
