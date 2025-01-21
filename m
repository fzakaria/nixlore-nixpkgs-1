From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-xtensa-lx106-embedded-8: init
Date: Tue, 21 Jan 2025 20:02:08 +0000
Message-ID: <375185.rc1924298377@nixpkgs.nixlore.dev>
In-Reply-To: <375185.patch.7be605ae84b3@nixpkgs.nixlore.dev>
References: <375185@nixpkgs.nixlore.dev> <375185.patch.7be605ae84b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375185#discussion_r1924298377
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

Can we use `autoPatchelfHook`?
