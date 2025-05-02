From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Fri, 02 May 2025 19:51:55 +0000
Message-ID: <386514.rc2072082122@nixpkgs.nixlore.dev>
In-Reply-To: <386514.rc2071922538@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev> <386514.rc2071922538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#discussion_r2072082122
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-system-monitor/package.nix b/pkgs/by-name/gn/gnome-system-monitor/package.nix
> @@ -49,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [
>      bash
> +    catch2_3

Ideally, yes. Unfortunately, the build system does not distinguish it so moving it to `checkInputs` would break the build with `doCheck=false`:

https://gitlab.gnome.org/GNOME/gnome-system-monitor/-/blob/main/meson.build#L54
