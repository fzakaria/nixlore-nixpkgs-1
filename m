From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gegl:_0.4.46_=E2=86=92_0.4.48?=
Date: Fri, 23 Feb 2024 23:31:44 +0000
Message-ID: <290698.rc1501268901@nixpkgs.nixlore.dev>
In-Reply-To: <290698.rc1499974758@nixpkgs.nixlore.dev>
References: <290698@nixpkgs.nixlore.dev> <290698.rc1499974758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290698#discussion_r1501268901
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gegl/default.nix b/pkgs/development/libraries/gegl/default.nix
> @@ -65,6 +56,7 @@ stdenv.mkDerivation rec {
>      vala
>      gobject-introspection
>      gtk-doc
> +    gi-docgen

Looking at the outputs the both docs appear to cover the same API.  And `gtk-doc` is actually [disabled by default](https://gitlab.gnome.org/GNOME/gegl/-/commit/239e060d71fc3a668374efecb0b173eee67eb381#ca9bb7eff80503c97c83505e8acea4002fd87ac6_10_10) so we should probably remove it (along with the docbook dependencies).

And the devdoc should be moved to devdoc output either way.
