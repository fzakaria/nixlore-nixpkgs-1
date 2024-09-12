From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: servo at 0-unstable-2024-09-09
Date: Thu, 12 Sep 2024 10:32:24 +0000
Message-ID: <337781.rc1756591516@nixpkgs.nixlore.dev>
In-Reply-To: <337781.patch.480915cd1515@nixpkgs.nixlore.dev>
References: <337781@nixpkgs.nixlore.dev> <337781.patch.480915cd1515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337781#discussion_r1756591516
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +  vulkan-loader,
> +  wayland,
> +  libGL,
> +  gnumake,
> +  makeWrapper,
> +  stdenv,
> +  darwin,
> +}:

Separating build and runtime dependencies makes this much more readable in my opinion:

```suggestion
{
  lib,
  stdenv,
  rustPlatform,
  fetchFromGitHub,

  # build deps
  cmake,
  dbus,
  gcc,
  git,
  gnumake,
  libxkbcommon,
  llvm,
  llvmPackages,
  m4,
  makeWrapper,
  perl,
  pkg-config,
  python3,
  vulkan-loader,
  which,
  yasm,
  zlib,

  # runtime deps
  cargo-deny,
  darwin,
  fontconfig,
  freetype,
  gst_all_1,
  libGL,
  libunwind,
  taplo,
  udev,
  wayland,
  xorg,
}:
```
