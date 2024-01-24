From: "kpcyrd" <kpcyrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sniffglue: enable darwin support
Date: Wed, 24 Jan 2024 18:25:10 +0000
Message-ID: <283346.rc1465375182@nixpkgs.nixlore.dev>
In-Reply-To: <283346.rc1465090046@nixpkgs.nixlore.dev>
References: <283346@nixpkgs.nixlore.dev> <283346.rc1465090046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283346#discussion_r1465375182
X-GitHub-Login: kpcyrd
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

The sandbox code in sniffglue is configured through `#[cfg(target_os = "linux")]`, if a BSD has `seccomp` in its pkg-config system it still won't be used and on Linux the build will fail if libseccomp is not available.
