From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpv: 0.39.0 -> 0.40.0
Date: Thu, 27 Mar 2025 12:46:02 +0000
Message-ID: <393399.rc2016500394@nixpkgs.nixlore.dev>
In-Reply-To: <393399.rc2016304948@nixpkgs.nixlore.dev>
References: <393399@nixpkgs.nixlore.dev> <393399.rc2016304948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393399#discussion_r2016500394
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -107,16 +107,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    postPatch = lib.concatStringsSep "\n" [
>      # Don't reference compile time dependencies or create a build outputs cycle
>      # between out and dev
>      ''
>        substituteInPlace meson.build \
> -        --replace-fail "conf_data.set_quoted('CONFIGURATION', configuration)" \
> +        --replace-fail "conf_data.set_quoted('CONFIGURATION', meson.build_options())" \

In 0.39.0, this part fixed an infinite build cycle (see the comment above).
As it got modified [upstream](https://github.com/mpv-player/mpv/commit/b52a67dde2bebc83f2413bd667602d837fd65019), I modified the line to fit the upstream one again.
So this still fixes an infinite build cycle and the comment above explains it.
