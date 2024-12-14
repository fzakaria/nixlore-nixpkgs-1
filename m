From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-unwrapped: re-enable elf-hack with LTO/LLD, disable with musl
Date: Sat, 14 Dec 2024 18:38:21 +0000
Message-ID: <365185.rc1885351832@nixpkgs.nixlore.dev>
In-Reply-To: <365185.patch.d692fcb5096c@nixpkgs.nixlore.dev>
References: <365185@nixpkgs.nixlore.dev> <365185.patch.d692fcb5096c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365185#discussion_r1885351832
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -402,9 +408,7 @@ buildStdenv.mkDerivation {
>       "--enable-lto=cross" # Cross-Language LTO
>       "--enable-linker=lld"
>    ]
> -  # elf-hack is broken when using clang+lld:
> -  # https://bugzilla.mozilla.org/show_bug.cgi?id=1482204
> -  ++ lib.optional (ltoSupport && (buildStdenv.hostPlatform.isAarch32 || buildStdenv.hostPlatform.isi686 || buildStdenv.hostPlatform.isx86_64)) "--disable-elf-hack"
> +  ++ lib.optional (isElfhackPlatform stdenv) (if elfhackSupport then ["--enable-elf-hack"] else ["--disable-elf-hack"])

```suggestion
  ++ lib.optional (isElfhackPlatform stdenv) (enableFeature elfhackSupport "elf-hack")
```
