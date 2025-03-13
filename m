From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: fix cross-compile
Date: Thu, 13 Mar 2025 08:54:01 +0000
Message-ID: <387241.rc1993051649@nixpkgs.nixlore.dev>
In-Reply-To: <387241.rc1984034867@nixpkgs.nixlore.dev>
References: <387241@nixpkgs.nixlore.dev> <387241.rc1984034867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387241#discussion_r1993051649
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
> @@ -292,6 +292,9 @@ stdenv.mkDerivation (finalAttrs: {
>      ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
>        "-DMAC_CODESIGN_ID=OFF"
> +    ]
> +    ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +      "-DRust_CARGO_TARGET=${stdenv.hostPlatform.rust.rustcTarget}"

I mainly did not to avoid a rebuild in the base case
