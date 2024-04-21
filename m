From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensplat: init at 1.1.2
Date: Sun, 21 Apr 2024 23:55:14 +0000
Message-ID: <305300.rc1573973237@nixpkgs.nixlore.dev>
In-Reply-To: <305300.rc1573554717@nixpkgs.nixlore.dev>
References: <305300@nixpkgs.nixlore.dev> <305300.rc1573554717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305300#discussion_r1573973237
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +let
> +  version = "1.1.2";
> +  torch = python3.pkgs.torch.override { inherit cudaSupport; };
> +  # Using a normal stdenv with cuda torch gives
> +  # ld: /nix/store/k1l7y96gv0nc685cg7i3g43i4icmddzk-python3.11-torch-2.2.1-lib/lib/libc10.so: undefined reference to `std::ios_base_library_init()@GLIBCXX_3.4.32'
> +  mkDerivation = (if cudaSupport then gcc12Stdenv else stdenv).mkDerivation;
> +in
> +mkDerivation {

"Externally" means you can set `stdenv` in top-level `all-packages.nix`.

Here is the reasoning:

when you have an expression like 


```nix
# myFancyProgram
{
  lib,
  stdenv,
  ffmpeg,
}:
```

then an end user can override the inputs as they please. Say, by using an older FFMPEG

```nix
myFancyProgram_ffmpeg2 = myFancyProgram.override { ffmpeg = ffmpeg2; };
```

Or even by setting the GCC version:

```nix
myFancyProgram_gcc5 = myFancyProgram.override { stdenv = if isLinux then gcc52Stdenv else gcc51Stdenv; };
```

In this sense, it is better to set those default values outside the Nix expression that defines `myFancyProgram`.
