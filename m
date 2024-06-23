From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: Write config.toml not config
Date: Sun, 23 Jun 2024 17:08:33 +0000
Message-ID: <321095.rc1650131434@nixpkgs.nixlore.dev>
In-Reply-To: <321095.patch.3f7663c1d7cb@nixpkgs.nixlore.dev>
References: <321095@nixpkgs.nixlore.dev> <321095.patch.3f7663c1d7cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321095#discussion_r1650131434
X-GitHub-Login: chuangzhu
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

```suggestion
mv "$cargoDepsCopy/.cargo/config" "$cargoDepsCopy/.cargo/config.toml"
config="$cargoDepsCopy/.cargo/config.toml";
```

I actually mean something like this, i.e. not moving it in the FOD output, but moving it after the FOD is unpacked and copied and made writable
