From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-ls: fix build with rust 1.80 and on darwin
Date: Sun, 15 Sep 2024 12:36:12 +0000
Message-ID: <341889.rc1760038720@nixpkgs.nixlore.dev>
In-Reply-To: <341889.patch.65b7be577ac9@nixpkgs.nixlore.dev>
References: <341889@nixpkgs.nixlore.dev> <341889.patch.65b7be577ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341889#discussion_r1760038720
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llm-ls/package.nix b/pkgs/by-name/ll/llm-ls/package.nix
> @@ -19,21 +24,43 @@ rustPlatform.buildRustPackage {
> [...]
>  
>    buildAndTestSubdir = "crates/llm-ls";
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = [ openssl ];
> +  buildInputs = [
> +    openssl

Have you checked whether this is necessary on Darwin?  Given that the package uses native-tls, it may not be.
