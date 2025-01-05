From: "mr-cheffy" <mr-cheffy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Sun, 05 Jan 2025 23:31:49 +0000
Message-ID: <363992.rc1903361154@nixpkgs.nixlore.dev>
In-Reply-To: <363992.rc1903168302@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.rc1903168302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r1903361154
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

That's weird, you don't build zen the same way you build firefox. But I dont know anything about nix so don't listen to me. I do want to state we are moving from `beta` to `release` branches, so you may want to update that
