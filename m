From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: enabled wayland support
Date: Sat, 06 Apr 2024 01:11:02 +0000
Message-ID: <301944.rc1554467876@nixpkgs.nixlore.dev>
In-Reply-To: <301944.patch.7dc39246a007@nixpkgs.nixlore.dev>
References: <301944@nixpkgs.nixlore.dev> <301944.patch.7dc39246a007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301944#discussion_r1554467876
X-GitHub-Login: ghost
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

what happens if this flag is set and wayland is not available? i'd suggest not wrapping so the behavior of the program is identical to what is in the docs: https://docs.warp.dev/help/known-issues#linux-1 or adding some booleans or something. idk.
