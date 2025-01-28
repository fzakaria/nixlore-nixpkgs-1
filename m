From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-xtensa-lx106-embedded-8: init
Date: Tue, 28 Jan 2025 21:41:05 +0000
Message-ID: <375185.rc1932893922@nixpkgs.nixlore.dev>
In-Reply-To: <375185.rc1924298377@nixpkgs.nixlore.dev>
References: <375185@nixpkgs.nixlore.dev> <375185.rc1924298377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375185#discussion_r1932893922
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcc-xtensa-lx106-embedded-8/package.nix b/pkgs/by-name/gc/gcc-xtensa-lx106-embedded-8/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
> +      patchelf --set-rpath ${
> +        lib.makeLibraryPath [
> +          "$out"
> +          stdenv.cc.cc
> +        ]
> +      } "$f" || true
> +    done

These `wrong ELF type` errors can be safely ignored.
