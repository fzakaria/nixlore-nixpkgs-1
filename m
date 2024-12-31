From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.libtorch-ffi: Fix the link to libtorch
Date: Tue, 31 Dec 2024 16:47:38 +0000
Message-ID: <367998.rc1900194442@nixpkgs.nixlore.dev>
In-Reply-To: <367998.rc1900183701@nixpkgs.nixlore.dev>
References: <367998@nixpkgs.nixlore.dev> <367998.rc1900183701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367998#discussion_r1900194442
X-GitHub-Login: sternenseemann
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

I think this should be `sysinfo = dontCheck super.sysinfo` here, as it used to be `doCheck = !…isDarwin`.
