From: "docbobo" <docbobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igir: 2.11.0 -> 3.0.2, adding support for darwin
Date: Sun, 12 Jan 2025 19:25:32 +0000
Message-ID: <372184.rc1912520687@nixpkgs.nixlore.dev>
In-Reply-To: <372184.rc1912519777@nixpkgs.nixlore.dev>
References: <372184@nixpkgs.nixlore.dev> <372184.rc1912519777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372184#discussion_r1912520687
X-GitHub-Login: docbobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igir/package.nix b/pkgs/by-name/ig/igir/package.nix
> @@ -2,46 +2,87 @@
> [...]
>    '';
>  
> -  nativeBuildInputs = [ autoPatchelfHook ];
> +  buildInputs = [
> +    (lib.getLib stdenv.cc.cc)
> +    SDL2
> +    libuv
> +    lz4

@eljamm That's what I incorrectly said: while the autopatchelf hook finds all binaries, I had to manually patch them for darwin. And I initially missed maxcso, which is the component requiring those dependencies.
