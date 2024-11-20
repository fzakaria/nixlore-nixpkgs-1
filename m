From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Wed, 20 Nov 2024 09:45:43 +0000
Message-ID: <337010.rc1849974083@nixpkgs.nixlore.dev>
In-Reply-To: <337010.patch.3ec64f388b4a@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.patch.3ec64f388b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1849974083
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

I think we should add `nasm` to `nativeBuildInputs` instead, and then unset `AS` here. This worked in my local testing.

Note that nasm will probably only work for x86/x86_64 systems, so perhaps guard this behind `stdenv.hostPlatform.isx86`

The reason why `env.AS` didn't work, is that stdenv sets its own value during build/
