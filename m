From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.libtorch-ffi: Fix the link to libtorch
Date: Wed, 01 Jan 2025 07:18:22 +0000
Message-ID: <367998.rc1900338611@nixpkgs.nixlore.dev>
In-Reply-To: <367998.rc1900183701@nixpkgs.nixlore.dev>
References: <367998@nixpkgs.nixlore.dev> <367998.rc1900183701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367998#discussion_r1900338611
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -388,6 +388,10 @@ self: super: ({
>    http-reverse-proxy = dontCheck super.http-reverse-proxy;
>    servant-auth-server = dontCheck super.servant-auth-server;
>  
> +  sysinfo = overrideCabal (orig: {
> +    doCheck = true;

@maralorn @sternenseemann 
It was wrong. Thanks for pointing that out. I've fixed it.
