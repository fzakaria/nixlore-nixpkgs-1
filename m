From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus: fix cross compilation
Date: Tue, 21 Jan 2025 01:15:16 +0000
Message-ID: <373662.rc1922951500@nixpkgs.nixlore.dev>
In-Reply-To: <373662.patch.b3b72ef09737@nixpkgs.nixlore.dev>
References: <373662@nixpkgs.nixlore.dev> <373662.patch.b3b72ef09737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373662#discussion_r1922951500
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
> @@ -100,6 +101,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    mesonFlags = [
>      "-Ddocs=true"
> +    "--cross-file=${writeText "crossfile.conf" ''

It only appears to be used for tests:

https://gitlab.gnome.org/GNOME/nautilus/-/blob/9d5769c73d82280129ab3ff1156d3d9f2eac625d/test/automated/displayless/meson.build#L1

Perhaps it would be better to disable tests since we do not run them anyway.

https://gitlab.gnome.org/GNOME/nautilus/-/blob/9d5769c73d82280129ab3ff1156d3d9f2eac625d/meson_options.txt#L58
