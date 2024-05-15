From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] top-level/all-packages: misc changes to support native FreeBSD
Date: Wed, 15 May 2024 08:20:39 +0000
Message-ID: <311789.rc1601174320@nixpkgs.nixlore.dev>
In-Reply-To: <311789.patch.6b39c14f0ff8@nixpkgs.nixlore.dev>
References: <311789@nixpkgs.nixlore.dev> <311789.patch.6b39c14f0ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311789#discussion_r1601174320
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22495,7 +22496,13 @@ with pkgs;
> [...]
> +          then libcCross
> +        else if stdenv.cc.nativeLibc
> +          then {
> +            pname = "libc-${stdenv.hostPlatform.system}";
> +            version = "native";
> +            dev = stdenv.cc.nativePrefix;
> +          }
>          else stdenv.cc.libc)

Do we not have a stdenv.cc.libc on FreeBSD?
