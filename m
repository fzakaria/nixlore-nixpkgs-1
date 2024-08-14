From: "Builditluc" <Builditluc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wiki-tui: fix compilation with rust 1.80
Date: Wed, 14 Aug 2024 09:07:19 +0000
Message-ID: <334569.rc1716571837@nixpkgs.nixlore.dev>
In-Reply-To: <334569.rc1716567294@nixpkgs.nixlore.dev>
References: <334569@nixpkgs.nixlore.dev> <334569.rc1716567294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334569#discussion_r1716571837
X-GitHub-Login: Builditluc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/wiki-tui/default.nix b/pkgs/misc/wiki-tui/default.nix
> @@ -19,25 +20,29 @@ rustPlatform.buildRustPackage rec {
> [...]
>      openssl
> -  ] ++ lib.optionals stdenv.isDarwin [
> -    Security
> -  ];
> +  ] ++ lib.optionals stdenv.isDarwin [ Security ];
>  
> -  cargoHash = "sha256-rKTR7vKt8woWAn7XgNYFiWu4KSiZYhaH+PLEIOfbNIY=";
> +  # Note: bump `time` dependency to be able to build with rust 1.80, should be removed on the next

(I'm the maintainer of the package) Upstream has a lot of changes already in `main`, most of which aren't compatible with 0.8.2 (changing the UI framework)
