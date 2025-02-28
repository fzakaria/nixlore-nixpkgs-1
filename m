From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: avoid using system curl on darwin (again)
Date: Fri, 28 Feb 2025 10:49:13 +0000
Message-ID: <385702.rc1975208132@nixpkgs.nixlore.dev>
In-Reply-To: <385702.patch.5892776ee2ae@nixpkgs.nixlore.dev>
References: <385702@nixpkgs.nixlore.dev> <385702.patch.5892776ee2ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385702#discussion_r1975208132
X-GitHub-Login: alyssais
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

lib.getLib?
