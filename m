From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidenv: fix NDK toolchains
Date: Mon, 20 May 2024 19:06:11 +0000
Message-ID: <300386.rc1607161655@nixpkgs.nixlore.dev>
In-Reply-To: <300386.patch.521ab4f5449a@nixpkgs.nixlore.dev>
References: <300386@nixpkgs.nixlore.dev> <300386.patch.521ab4f5449a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300386#discussion_r1607161655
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

I needed to add
```suggestion
  lib_paths = lib.makeLibraryPath (with pkgs; [ libcxx libxml2 ]);
```
to get my app working.

I'm not sure if there's more than this issue, if a different bundled lib is needed.

Maybe checking `/nix/store/<androidsdk-path>/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/lib/` is worth it? (I have no clue what I'm talking about, but I've found libxml2 there at least)
