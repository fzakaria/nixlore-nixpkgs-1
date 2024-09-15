From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-ls: fix build with rust 1.80 and on darwin
Date: Sun, 15 Sep 2024 16:07:40 +0000
Message-ID: <341889.rc1760104590@nixpkgs.nixlore.dev>
In-Reply-To: <341889.rc1760038720@nixpkgs.nixlore.dev>
References: <341889@nixpkgs.nixlore.dev> <341889.rc1760038720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341889#discussion_r1760104590
X-GitHub-Login: maxbrunet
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

You're right, I have been able to build it without, just need `libiconv` on Darwin
