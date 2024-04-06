From: "xiro-codes" <xiro-codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: enabled wayland support
Date: Sat, 06 Apr 2024 01:38:35 +0000
Message-ID: <301944.rc1554477398@nixpkgs.nixlore.dev>
In-Reply-To: <301944.rc1554467876@nixpkgs.nixlore.dev>
References: <301944@nixpkgs.nixlore.dev> <301944.rc1554467876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301944#discussion_r1554477398
X-GitHub-Login: xiro-codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
> @@ -64,6 +67,10 @@ linux = stdenv.mkDerivation (finalAttrs:  {
>  
>      runHook postInstall
>    '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/warp-terminal --set WARP_ENABLE_WAYLAND 1

https://github.com/warpdotdev/Warp/issues/4240#issuecomment-1961993281 although i have no issue warp considers it unstable so its  not a bad idea to make it opt in rather than the default. The wayland support is very usable as of the last few updates.
