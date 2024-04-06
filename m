From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: enabled wayland support
Date: Sat, 06 Apr 2024 00:42:04 +0000
Message-ID: <301944.rc1554458314@nixpkgs.nixlore.dev>
In-Reply-To: <301944.rc1554419623@nixpkgs.nixlore.dev>
References: <301944@nixpkgs.nixlore.dev> <301944.rc1554419623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301944#discussion_r1554458314
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
> @@ -35,12 +37,13 @@ linux = stdenv.mkDerivation (finalAttrs:  {
> [...]
> -  nativeBuildInputs = [ autoPatchelfHook zstd ];
> +  nativeBuildInputs = [ autoPatchelfHook zstd makeWrapper];
>  
>    buildInputs = [
>      curl
>      fontconfig
>      stdenv.cc.cc.lib # libstdc++.so libgcc_s.so
> +    wayland

I think that the `makeWrapper` is needed for the wayland flag, but yeah, I should move that to runtime
