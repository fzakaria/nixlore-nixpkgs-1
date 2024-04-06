From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: enabled wayland support
Date: Sat, 06 Apr 2024 01:17:14 +0000
Message-ID: <301944.rc1554471838@nixpkgs.nixlore.dev>
In-Reply-To: <301944.rc1554467876@nixpkgs.nixlore.dev>
References: <301944@nixpkgs.nixlore.dev> <301944.rc1554467876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301944#discussion_r1554471838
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

From what I can tell, it fallbacks to x11, this just sets wayland priority higher. If I run it on Xorg it's being picked up by xeyes as a proper x11 app. The thing that's linked to the known-issues you sent seems to be for WSL on windows, but I also saw this? https://github.com/warpdotdev/Warp/issues/4628. I'm confused on whether or not wayland is stable. If it isn't then I agree that it should just be a flag and then we can set it to default later.
