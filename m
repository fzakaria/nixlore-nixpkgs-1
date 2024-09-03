From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gstreamer: disable Rust if unavailable
Date: Tue, 03 Sep 2024 14:42:12 +0000
Message-ID: <338999.rc1742198509@nixpkgs.nixlore.dev>
In-Reply-To: <338999.rc1742180152@nixpkgs.nixlore.dev>
References: <338999@nixpkgs.nixlore.dev> <338999.rc1742180152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338999#discussion_r1742198509
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -313,19 +314,7 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
> -      "riscv64-linux" "s390x-linux" "x86_64-linux"
> -      "aarch64-netbsd" "armv7l-netbsd" "i686-netbsd" "powerpc-netbsd"
> -      "x86_64-netbsd"
> -      "i686-openbsd" "x86_64-openbsd"
> -      "i686-windows" "x86_64-windows"
> -    ];
> +    platforms = rustc.tier1TargetPlatforms;
> +    badPlatforms = rustc.badTargetPlatforms;

I see. I think my confusion here was mainly around the naming of the variables including `Target`. I look at `badPlatforms = rustc.badTargetPlatforms;` and I think “wait, but you can’t really use `badPlatforms` like that to exclude `targetPlatform`s, is this a mistake?”. But I understand why it’s like this now, and I’m not sure if renaming the variable would be good or not.
