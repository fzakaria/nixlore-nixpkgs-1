From: "benwis" <benwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-leptos: 0.2.2 -> 0.2.5
Date: Thu, 07 Dec 2023 00:35:32 +0000
Message-ID: <272218.rc1418160095@nixpkgs.nixlore.dev>
In-Reply-To: <272218.patch.3d3a4f69bb9b@nixpkgs.nixlore.dev>
References: <272218@nixpkgs.nixlore.dev> <272218.patch.3d3a4f69bb9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272218#discussion_r1418160095
X-GitHub-Login: benwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-leptos/default.nix b/pkgs/development/tools/rust/cargo-leptos/default.nix
> @@ -15,24 +14,20 @@ let
> [...]
>    };
>  
> -  nativeBuildInputs = optionals (!isDarwin) [ pkg-config ];
> -
> -  buildInputs = optionals (!isDarwin) [
> -    openssl
> -  ] ++ optionals isDarwin [
> +  buildInputs = optionals isDarwin [

Looks like Mac wants us to add SystemConfiguration here next to Security
