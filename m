From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: split out the Darwin build into a separate expression
Date: Tue, 11 Jun 2024 12:46:06 +0000
Message-ID: <319047.rc1634823973@nixpkgs.nixlore.dev>
In-Reply-To: <319047.rc1634822405@nixpkgs.nixlore.dev>
References: <319047@nixpkgs.nixlore.dev> <319047.rc1634822405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319047#discussion_r1634823973
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23285,10 +23285,12 @@ with pkgs;
>    # Default libGLU
>    libGLU = mesa_glu;
>  
> -  mesa = darwin.apple_sdk_11_0.callPackage ../development/libraries/mesa {
> -    inherit (darwin.apple_sdk_11_0.frameworks) OpenGL;

I don't think it ever was, actually - it's only ever dlopened from a fixed path.
