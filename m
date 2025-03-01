From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: avoid using system curl on darwin (again)
Date: Sat, 01 Mar 2025 01:38:04 +0000
Message-ID: <385702.rc1976207467@nixpkgs.nixlore.dev>
In-Reply-To: <385702.rc1975208132@nixpkgs.nixlore.dev>
References: <385702@nixpkgs.nixlore.dev> <385702.rc1975208132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385702#discussion_r1976207467
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -53,16 +53,21 @@ rec {
> [...]
> +        # (or similar) here. It causes strange effects where rustc loads
> +        # the wrong libraries in a bootstrap-build causing failures that
> +        # are very hard to track down. For details, see
> +        # https://github.com/rust-lang/rust/issues/34722#issuecomment-232164943
> +      ''
> +      + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +        install_name_tool -change "/usr/lib/libcurl.4.dylib" \
> +        "${curl.out}/lib/libcurl.4.dylib" "$out/bin/cargo"

I replaced this and the other instance of `curl.out`. Thanks!
