From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidenv: fix NDK toolchains
Date: Mon, 20 May 2024 22:29:49 +0000
Message-ID: <300386.rc1607355934@nixpkgs.nixlore.dev>
In-Reply-To: <300386.rc1607161655@nixpkgs.nixlore.dev>
References: <300386@nixpkgs.nixlore.dev> <300386.rc1607161655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300386#discussion_r1607355934
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
> @@ -6,6 +6,7 @@ let
>    runtime_paths = lib.makeBinPath (with pkgsHostHost; [
>      coreutils file findutils gawk gnugrep gnused jdk python3 which
>    ]) + ":${platform-tools}/platform-tools";
> +  lib_paths = lib.makeLibraryPath (with pkgs; [ libcxx ]);

Yes I know, it fixes that particular issue in the reproduction of that issue, but it doesn't seem to fix the broken NDK in the way that I get android apps compiled that seem to depend on the bundled `libxml2`.

I'm trying to run the `with_winit` example of [vello](https://github.com/linebender/vello) with `cargo apk run --release -p with_winit`, I'm using the `shell.nix`  in the [nixpkgs example androidenv](https://github.com/NixOS/nixpkgs/blob/26c9d4cc4893a6bdd31dcf9f10edc97c8d6a0b84/pkgs/development/mobile/androidenv/examples/shell.nix).

Anyway I've opened #313255 as alternative.
