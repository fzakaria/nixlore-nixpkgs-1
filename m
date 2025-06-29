From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anarch: fix and enable strictDeps build
Date: Sun, 29 Jun 2025 10:05:10 +0000
Message-ID: <412487.rc2173696988@nixpkgs.nixlore.dev>
In-Reply-To: <412487.rc2118166154@nixpkgs.nixlore.dev>
References: <412487@nixpkgs.nixlore.dev> <412487.rc2118166154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412487#discussion_r2173696988
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anarch/package.nix b/pkgs/by-name/an/anarch/package.nix
> @@ -17,6 +17,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-KmuJruzQRFunhwUGz3bHhXgtD2m4+5Vk0n7xhzVBMWs=";
>    };
>  
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    SDL2

It's not in the closure if that's what you're asking:
```console
$ nix-store --query --references /nix/store/s0k4bb8j8fsihkcycxl7iscmla8pkbdh-anarch-aarch64-unknown-linux-gnu-1.0-unstable-2023-09-08
/nix/store/lszyaxb0arp8w8lybbfr3rvvvx2avwgq-glibc-aarch64-unknown-linux-gnu-2.40-66
/nix/store/3r04mjjcx28i8gl0rp7cyr59wnxhxwdd-sdl2-compat-aarch64-unknown-linux-gnu-2.32.56
```
During building it relies on `sdl2-config` which is a bash script but it comes from the `x86_64-linux` version since it's in `nativeBuildInputs`.
