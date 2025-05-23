From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squirreldisk: use cargo-tauri.hook, add darwin support, refactor
Date: Fri, 23 May 2025 01:27:20 +0000
Message-ID: <406914.rc2103639277@nixpkgs.nixlore.dev>
In-Reply-To: <406914.patch.6e0bcfca24a7@nixpkgs.nixlore.dev>
References: <406914@nixpkgs.nixlore.dev> <406914.patch.6e0bcfca24a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406914#discussion_r2103639277
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squirreldisk/package.nix b/pkgs/by-name/sq/squirreldisk/package.nix
> @@ -26,92 +32,75 @@ let
> [...]
> +  ];
>  
> -    # Copy pdu binary from nixpkgs, since the default packaged binary has issues.
> -    cp ${parallel-disk-usage}/bin/pdu bin/pdu-${stdenv.hostPlatform.config}
> +  postPatch = ''
> +    # Use pdu binary from nixpkgs instead of the vendored prebuilt binary
> +    rm src-tauri/bin/pdu-*
> +    cp ${parallel-disk-usage}/bin/pdu src-tauri/bin/pdu-${stdenv.hostPlatform.rust.rustcTarget}

Previously this was `stdenv.hostPlatform.config`, however `stdenv.hostPlatform.rust.rustcTarget` is the actually correct name here.

`aarch64-darwin` is called `aarch64-apple-darwin` by `.rust.rustcTarget`, but it's called `arm64-apple-darwin` by `.config` for whatever reason...
