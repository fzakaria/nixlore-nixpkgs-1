From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: split out the Darwin build into a separate expression
Date: Tue, 11 Jun 2024 15:03:04 +0000
Message-ID: <319047.rc1635050369@nixpkgs.nixlore.dev>
In-Reply-To: <319047.patch.dda100f27bcd@nixpkgs.nixlore.dev>
References: <319047@nixpkgs.nixlore.dev> <319047.patch.dda100f27bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319047#discussion_r1635050369
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23285,10 +23285,12 @@ with pkgs;
> [...]
>    libGLU = mesa_glu;
>  
> -  mesa = darwin.apple_sdk_11_0.callPackage ../development/libraries/mesa {
> -    inherit (darwin.apple_sdk_11_0.frameworks) OpenGL;
> -    inherit (darwin.apple_sdk_11_0.libs) Xplugin;
> -  };
> +  mesa = if stdenv.isDarwin
> +    then darwin.apple_sdk_11_0.callPackage ../development/libraries/mesa/darwin.nix {

Do you know what's special about `apple_sdk_11_0`, such that it's the right package set as opposed to any other Apple SDK?
