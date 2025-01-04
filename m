From: "mr-cheffy" <mr-cheffy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Sat, 04 Jan 2025 23:34:40 +0000
Message-ID: <363992.rc1903168302@nixpkgs.nixlore.dev>
In-Reply-To: <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r1903168302
X-GitHub-Login: mr-cheffy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
> @@ -0,0 +1,440 @@
> [...]
> +      echo "ac_add_options --with-libclang-path=/usr/lib64" >> ./configs/linux/mozconfig
> +
> +      # linux mozconfig
> +      sed -i 's/x86-\(64\|64-v3\)/native/g' ./configs/linux/mozconfig
> +      sed -i 's/x86_64-pc-linux/aarch64-linux-gnu/g' ./configs/linux/mozconfig
> +
> +      # eme/widevine must be disabled on arm64 (thx google)
> +      sed -i '/--enable-eme/s/^/# /' ./configs/common/mozconfig

You can just set `exoirt SURFER_COMPAT="arm64"` at build time
