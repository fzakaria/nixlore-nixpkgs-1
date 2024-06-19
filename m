From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easytag: fix ogg corruption, darwin build, add maintainer
Date: Wed, 19 Jun 2024 13:00:43 +0000
Message-ID: <320833.rc1646165879@nixpkgs.nixlore.dev>
In-Reply-To: <320833.rc1646013461@nixpkgs.nixlore.dev>
References: <320833@nixpkgs.nixlore.dev> <320833.rc1646013461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320833#discussion_r1646165879
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easytag/default.nix b/pkgs/applications/audio/easytag/default.nix
> @@ -1,25 +1,65 @@
> [...]
> +    hash = "sha256-/FHukqcF48WXnf8WVfdJbv+2i5jxraBUfoy7wDO2fdU=";
>    };
>  
> +  patches = [
> +    # https://gitlab.gnome.org/GNOME/easytag/-/merge_requests/8
> +    # Borrowed from Gentoo
> +    (fetchpatch {
> +      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/media-sound/easytag/files/easytag-2.4.3-ogg-corruption.patch";

@symphorien well spotted, will do!
