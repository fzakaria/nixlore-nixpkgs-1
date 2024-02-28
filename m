From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc-bin: init at 3.0.20
Date: Wed, 28 Feb 2024 23:04:20 +0000
Message-ID: <291405.rc1506779790@nixpkgs.nixlore.dev>
In-Reply-To: <291405.patch.ea99f64cdec0@nixpkgs.nixlore.dev>
References: <291405@nixpkgs.nixlore.dev> <291405.patch.ea99f64cdec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291405#discussion_r1506779790
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35972,6 +35972,15 @@ with pkgs;
> [...]
>    vkeybd = callPackage ../applications/audio/vkeybd { };
>  
> +  vlc-bin = vlc-bin-macos.override {
> +    variant = if (stdenv.isDarwin && stdenv.isAarch64)
> +              then "arm64"
> +              else if (stdenv.isDarwin && stdenv.isx86_64)
> +              then "intel64"
> +              else (throw "Unsupported system: ${stdenv.hostPlatform.system}");

I'd move that logic to `pkgs/by-name/vl/vlc-bin-macos/package.nix`. (but is the `-macos` suffix really necessary? The pattern seems unprecedented in Nixpkgs.)
