From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: refactor to add variant with enabled plugins
Date: Sun, 27 Oct 2024 21:34:35 +0000
Message-ID: <333837.rc1818186934@nixpkgs.nixlore.dev>
In-Reply-To: <333837.patch.79dd55af660f@nixpkgs.nixlore.dev>
References: <333837@nixpkgs.nixlore.dev> <333837.patch.79dd55af660f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333837#discussion_r1818186934
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmenu-rs/package.nix b/pkgs/by-name/dm/dmenu-rs/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  pkg-config,
> +  python3,
> +  rustPlatform,
> +  stdenv,
> +  xclip,
> +  xdg-utils,
> +  enablePlugins ? false,
> +}:

```suggestion
{
  lib,
  stdenv,
  fetchFromGitHub,

  # nativeBuildInputs
  cargo,
  m4,
  pkg-config,
  python3,
  rustPlatform,

  # buildInputs
  expat,
  fontconfig,
  libXft,
  libXinerama,
  aspell,
  xclip,
  xdg-utils,

  enablePlugins ? false,
}:
```
Arguments should be sorted in the appearing order. Also, `lib` and `stdenv` should go at the top.
