From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: enabled wayland support
Date: Mon, 08 Apr 2024 00:26:10 +0000
Message-ID: <301944.rc1555120150@nixpkgs.nixlore.dev>
In-Reply-To: <301944.rc1554467876@nixpkgs.nixlore.dev>
References: <301944@nixpkgs.nixlore.dev> <301944.rc1554467876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301944#discussion_r1555120150
X-GitHub-Login: imadnyc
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

Yeah, I saw that, but I was unsure about the wording. Is it unstable in WSL or just wayland in general?
