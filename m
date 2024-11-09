From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-focaltech-2808-a658: init at 1.94.4
Date: Sat, 09 Nov 2024 06:04:05 +0000
Message-ID: <354311.rc1835286178@nixpkgs.nixlore.dev>
In-Reply-To: <354311.rc1834484020@nixpkgs.nixlore.dev>
References: <354311@nixpkgs.nixlore.dev> <354311.rc1834484020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354311#discussion_r1835286178
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix b/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    ln -s -T $out/lib/${libso} $out/lib/libfprint-2.so
> +    ln -s -T $out/lib/${libso} $out/lib/libfprint-2.so.2
> +
> +    # generate pkg-config file
> +    mkdir $out/lib/pkgconfig
> +    cat <<EOF >$out/lib/pkgconfig/libfprint-2.pc
> +    ${pcText}
> +    EOF

This is why `placeholder "out"` is working, because all `placeholder "out"` are turned to `@out@` as the first step. source [`pkgs/build-support/make-pkgconfigitem/default.nix`](https://github.com/NixOS/nixpkgs/blob/62494509c9d31a2984c287afba5082c6bae7fcf7/pkgs/build-support/make-pkgconfigitem/default.nix#L21)

There is `substituteAllInPlace` call in `copyPkgconfigItems`, and `substituteAllInPlace` (see [doc](https://nixos.org/manual/nixpkgs/unstable/#fun-substituteAllInPlace)) replaces all `@var@` to `$var` when called. (which we call inside our dervation as a hook)
source: [`pkgs/build-support/setup-hooks/copy-pkgconfig-items.sh`](https://github.com/NixOS/nixpkgs/blob/62494509c9d31a2984c287afba5082c6bae7fcf7/pkgs/build-support/setup-hooks/copy-pkgconfig-items.sh#L42)

So exactly what Atemu said [here](https://github.com/NixOS/nixpkgs/pull/354311#discussion_r1834654158)
