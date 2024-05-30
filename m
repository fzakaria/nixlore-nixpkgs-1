From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-startupitem: add `prependExtraArgs` and `appendExtraArgs`
Date: Thu, 30 May 2024 20:01:26 +0000
Message-ID: <284161.rc1621366101@nixpkgs.nixlore.dev>
In-Reply-To: <284161.patch.c9de424f8727@nixpkgs.nixlore.dev>
References: <284161@nixpkgs.nixlore.dev> <284161.patch.c9de424f8727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284161#discussion_r1621366101
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-startupitem/default.nix b/pkgs/build-support/make-startupitem/default.nix
> @@ -18,10 +20,16 @@ stdenv.mkDerivation {
>    name = "autostart-${name}";
>    priority = 5;
>  
> -  buildCommand = ''
> +  buildCommand = let
> +    argsStart = if extraArgsStart != [] then "${lib.escapeRegex (lib.escapeShellArgs extraArgsStart)} " else "";

Can you use `lib.optionalString` instead of if/then/else?
