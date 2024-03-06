From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Wed, 06 Mar 2024 05:33:14 +0000
Message-ID: <288644.rc1513843780@nixpkgs.nixlore.dev>
In-Reply-To: <288644.patch.9f27b3505322@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.patch.9f27b3505322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1513843780
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zluda/package.nix b/pkgs/by-name/zl/zluda/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    ln -s libcusparse.so $out/lib/libcusparse.so.11
> +    ln -s libcufft.so    $out/lib/libcufft.so.10
> +    ln -s libcudnn.so    $out/lib/libcudnn.so.8
> +    ln -s libcudnn.so    $out/lib/libcudnn.so.7
> +    ln -s libnvcuda.so   $out/lib/libcuda.so.1
> +    ln -s libnvcuda.so   $out/lib/libcuda.so
> +    ln -s libcublas.so   $out/lib/libcublas.so.11
> +    ln -s libcublas.so   $out/lib/libcublas.so.10

You could proof this against future version updates with
```nix
  preInstall = ''
    mkdir -p $out/lib/
    find target/release/ -maxdepth 1 -type l -name '*.so*' -exec \
      cp --recursive --no-clobber --target-directory=$out/lib/ {} +
  '';
```
(This took me way longer to figure out than I care to admit.)
In parallel, it would probably good to poke upstream about respecting `env!("CARGO_TARGET_DIR")` [here](https://github.com/vosen/ZLUDA/blob/af0216b1a000cb2f8b705611a9198c916cca3146/xtask/src/main.rs#L218-L219).
