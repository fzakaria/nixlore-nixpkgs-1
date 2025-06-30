From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: refresh package
Date: Mon, 30 Jun 2025 09:02:19 +0000
Message-ID: <421185.rc2174584830@nixpkgs.nixlore.dev>
In-Reply-To: <421185.patch.aadf162b280a@nixpkgs.nixlore.dev>
References: <421185@nixpkgs.nixlore.dev> <421185.patch.aadf162b280a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421185#discussion_r2174584830
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
> @@ -1,300 +1,143 @@
> [...]
> +  # https://github.com/NixOS/nixpkgs/pull/420487
> +  older-libxml2 = libxml2.overrideAttrs rec {
> +    version = "2.13.8";
> +    src = fetchurl {
> +      url = "mirror://gnome/sources/libxml2/${lib.versions.majorMinor version}/libxml2-${version}.tar.xz";
> +      hash = "sha256-J3KUyzMRmrcbK8gfL0Rem8lDW4k60VuyzSsOhZoO6Eo=";
> +    };
> +  };

Going out of our way to use a known vulnerable libxml2 version in a web browser does not seem like a good idea to me.
