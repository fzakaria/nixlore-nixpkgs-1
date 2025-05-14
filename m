From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squirreldisk: use cargo-tauri.hook, add darwin support, refactor
Date: Wed, 14 May 2025 13:38:48 +0000
Message-ID: <406914.rc2088976016@nixpkgs.nixlore.dev>
In-Reply-To: <406914.patch.6e0bcfca24a7@nixpkgs.nixlore.dev>
References: <406914@nixpkgs.nixlore.dev> <406914.patch.6e0bcfca24a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406914#discussion_r2088976016
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squirreldisk/package.nix b/pkgs/by-name/sq/squirreldisk/package.nix
> @@ -26,92 +32,75 @@ let
> [...]
> +    ./update-pdu-json-format.patch
> +  ];
>  
> -    # Copy pdu binary from nixpkgs, since the default packaged binary has issues.
> -    cp ${parallel-disk-usage}/bin/pdu bin/pdu-${stdenv.hostPlatform.config}
> +  postPatch = ''
> +    # Use pdu binary from nixpkgs instead of the vendored prebuilt binary
> +    rm src-tauri/bin/pdu-*

Note: This line was added so that we don't accidentally use any of the bundled binaries.
I don't know how it could possibly happen, but I think it's better like this.
