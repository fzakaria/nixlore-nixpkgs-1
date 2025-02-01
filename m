From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adwaita-fonts: init at v48.2
Date: Sat, 01 Feb 2025 21:43:59 +0000
Message-ID: <378641.rc1938351396@nixpkgs.nixlore.dev>
In-Reply-To: <378641.patch.42d5c4966534@nixpkgs.nixlore.dev>
References: <378641@nixpkgs.nixlore.dev> <378641.patch.42d5c4966534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378641#discussion_r1938351396
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adwaita-fonts/package.nix b/pkgs/by-name/ad/adwaita-fonts/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = {
> +    description = "Adwaita Sans, a variation of Inter, and Adwaita Mono, Iosevka customized to match Inter.";
> +    homepage = "https://gitlab.gnome.org/GNOME/adwaita-fonts";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ lib.maintainers.qxrein ];
> +  };
> +}

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "adwaita-fonts";
  version = "48.2";

  src = fetchFromGitLab {
    domain = "gitlab.gnome.org";
    owner = "GNOME";
    repo = "adwaita-fonts";
    rev = "${finalAttrs.version}";
    hash = "sha256-rXr4U5k0MUz766F5kVssZfM6Ra/hQOe/HLpGss2aZuo=";
  };

  nativeBuildInputs = [
    pkg-config
    meson
    ninja
  ];

  buildInputs = [
    glib
    gnome-common
  ];

  meta = {
    description = "Adwaita Sans, a variation of Inter, and Adwaita Mono, Iosevka customized to match Inter.";
    homepage = "https://gitlab.gnome.org/GNOME/adwaita-fonts";
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.linux;
    maintainers = [ lib.maintainers.qxrein ];
  };
})
```
This is preferred over the `rec` keyword.
