From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sniffglue: enable darwin support
Date: Wed, 24 Jan 2024 15:49:57 +0000
Message-ID: <283346.rc1465135115@nixpkgs.nixlore.dev>
In-Reply-To: <283346.rc1465090046@nixpkgs.nixlore.dev>
References: <283346@nixpkgs.nixlore.dev> <283346.rc1465090046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283346#discussion_r1465135115
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sniffglue/default.nix b/pkgs/tools/networking/sniffglue/default.nix
> @@ -15,13 +22,17 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = [ libpcap libseccomp ];
> +  buildInputs = [
> +    libpcap
> +  ] ++ lib.meta.availableOn stdenv.hostPlatform libseccomp [

Indeed `libseccomp` (or just, seccomp) is only available on linux, but it's our human knowledge not some concrete truth. It can be broken on linux-musl, it can be broken on some specific architecture, it can be one day supported on bsd or even windows. `availableOn` better represents the actual condition we are checking with.
