From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpv: 0.39.0 -> 0.40.0
Date: Thu, 27 Mar 2025 11:25:49 +0000
Message-ID: <393399.rc2016304948@nixpkgs.nixlore.dev>
In-Reply-To: <393399.patch.a55c3c56539d@nixpkgs.nixlore.dev>
References: <393399@nixpkgs.nixlore.dev> <393399.patch.a55c3c56539d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393399#discussion_r2016304948
X-GitHub-Login: Yarny0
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

I'm neither an mpv expert, nor a meson expert, but the reason for this change should probably be noted in the commit message.  I don't see this as a requirement, however.
