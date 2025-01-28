From: "dko1905" <dko1905@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-xtensa-lx106-embedded-8: init
Date: Tue, 28 Jan 2025 14:45:35 +0000
Message-ID: <375185.rc1932302532@nixpkgs.nixlore.dev>
In-Reply-To: <375185.rc1924298377@nixpkgs.nixlore.dev>
References: <375185@nixpkgs.nixlore.dev> <375185.rc1924298377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375185#discussion_r1932302532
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

I'm not sure why, but something goes wrong during autoPatchelfHook.
The hook AFAIK has two steps, 1 it removes unnecessary paths from the RDPATH of the binary and then 2 it patches the libraries in the binary. The second step seems to fail with `wrong ELF type`-error.

Build logs using autoPatchelfHook: https://pastebin.com/7x3x66Ga

I think manually patching the binaries is a good compromise to get it working, and using the autoPatchelfHook can be a fix later.

I've also seen a project creating wrappers using `buildFHSUserEnv` ([here](https://github.com/mirrexagon/nixpkgs-esp-dev/blob/master/pkgs/esp8266-rtos-sdk/esp8266-toolchain-bin.nix)), but I'm not sure if that is better or worse.
