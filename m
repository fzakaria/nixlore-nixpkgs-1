From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [v2] rust: Write to .cargo/config.toml instead of .cargo/config
Date: Tue, 03 Sep 2024 16:27:00 +0000
Message-ID: <331167.rc1742351914@nixpkgs.nixlore.dev>
In-Reply-To: <331167.patch.17b3df2861d0@nixpkgs.nixlore.dev>
References: <331167@nixpkgs.nixlore.dev> <331167.patch.17b3df2861d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331167#discussion_r1742351914
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -22,17 +22,17 @@ cargoSetupPostUnpackHook() {
>          mkdir .cargo
>      fi
>  
> -    config="$cargoDepsCopy/.cargo/config";
> +    config="$cargoDepsCopy/.cargo/config.toml";

Non‐blocking nit: If we’re changing this hook anyway we could get rid of this unnecessary `;`.
