From: "dko1905" <dko1905@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-xtensa-lx106-embedded-8: init
Date: Wed, 29 Jan 2025 13:46:11 +0000
Message-ID: <375185.rc1933909601@nixpkgs.nixlore.dev>
In-Reply-To: <375185.rc1924298377@nixpkgs.nixlore.dev>
References: <375185@nixpkgs.nixlore.dev> <375185.rc1924298377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375185#discussion_r1933909601
X-GitHub-Login: dko1905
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

> These wrong ELF type errors can be safely ignored.

I don't know if you can test it yourself, but I get the following error while trying to run the `gcc` exetuable when using the autoPatchelfHook on NixOS:
![image](https://github.com/user-attachments/assets/672da8ba-ad54-4cb9-af21-e21def7ceefd)

The change is removing the `dontFixup` and changing `installPhase` to only `cp -r . $out`

The code that works:
```sh
  # installPhase = ''
  #   cp -r . $out
  #   find $out -type f | while read f; do
  #     patchelf "$f" > /dev/null 2>&1 || continue
  #     patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
  #     patchelf --set-rpath ${
  #       lib.makeLibraryPath [ "$out" stdenv.cc.cc ]
  #     } "$f" || true
  #   done
  # '';
```

Doesn't it do more than the autoPatchelfHook? It makes a lib path using itself, I'm not sure if the default autoPatchelfHook does that.
