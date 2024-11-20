From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Wed, 20 Nov 2024 09:48:30 +0000
Message-ID: <337010.rc1849978818@nixpkgs.nixlore.dev>
In-Reply-To: <337010.rc1849974083@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.rc1849974083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1849978818
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davs2/package.nix b/pkgs/by-name/da/davs2/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  preConfigure = ''
> +    # Generate version.h
> +    ./version.sh
> +    cd build/linux
> +
> +    # When setting this over `env.AS` it gets ignored
> +    export AS=${lib.getExe buildPackages.nasm}

Prior art: https://github.com/NixOS/nixpkgs/blob/f17c1d575af7d0d791dc3adbb29c4c85c5ea916c/pkgs/by-name/x2/x264/package.nix#L34-L36
