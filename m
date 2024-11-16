From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix installCheck on aarch64-darwin
Date: Sat, 16 Nov 2024 21:53:27 +0000
Message-ID: <355853.rc1845247464@nixpkgs.nixlore.dev>
In-Reply-To: <355853.rc1844927755@nixpkgs.nixlore.dev>
References: <355853@nixpkgs.nixlore.dev> <355853.rc1844927755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355853#discussion_r1845247464
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
> @@ -149,6 +149,10 @@ stdenv.mkDerivation rec {
>  
>    # validate dynamic linkage
>    doInstallCheck = true;
> +  preInstallCheck = if stdenv.hostPlatform.isDarwin then ''
> +    DYLD_LIBRARY_PATH=$out/lib
> +    export DYLD_LIBRARY_PATH
> +  '' else null;

ofborg thinks it's fine.
