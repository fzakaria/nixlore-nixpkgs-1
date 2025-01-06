From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Mon, 06 Jan 2025 01:25:53 +0000
Message-ID: <363992.rc1903396697@nixpkgs.nixlore.dev>
In-Reply-To: <363992.rc1903168302@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.rc1903168302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r1903396697
X-GitHub-Login: eveeifyeve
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

> I do want to state we are moving from `beta` to `release` branches, so you may want to update that

I will update the source when the time that zen browser has a release tag for `release` as we use a tag system in [src here](https://github.com/NixOS/nixpkgs/blob/0a05a1d65399eacf7fd82c48f052967569d667c4/pkgs/by-name/ze/zen-browser-unwrapped/package.nix#L113)
