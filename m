From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Wed, 30 Oct 2024 16:39:56 +0000
Message-ID: <337010.rc1823011588@nixpkgs.nixlore.dev>
In-Reply-To: <337010.patch.2d6d7a58d88b@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.patch.2d6d7a58d88b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1823011588
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xavs2/package.nix b/pkgs/by-name/xa/xavs2/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  configureFlags = lib.optionals (!stdenv.hostPlatform.isStatic) [
> +    (lib.enableFeature true "shared")
> +    "--system-libxavs2"
> +  ];
> +
> +  postInstall = lib.optionalString (!stdenv.hostPlatform.isStatic) ''
> +    rm $lib/lib/*.a
> +  '';

Do we normally delete static libraries entirely like this? I thought `isStatic` was about whether executables were linked statically.
