From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Make gnome-keyring PAM module components configurable
Date: Tue, 06 Feb 2024 15:45:34 +0000
Message-ID: <284173.rc1480063007@nixpkgs.nixlore.dev>
In-Reply-To: <284173.patch.3e995f1e233e@nixpkgs.nixlore.dev>
References: <284173@nixpkgs.nixlore.dev> <284173.patch.3e995f1e233e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284173#discussion_r1480063007
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-keyring/default.nix b/pkgs/desktops/gnome/core/gnome-keyring/default.nix
> @@ -33,6 +33,13 @@ stdenv.mkDerivation rec {
>      sha256 = "x/TQQMx2prf+Z+CO+RBpEcPIDUD8iMv8jiaEpMlG4+Y=";
>    };
>  
> +  patches = [
> +    # Make the components started via PAM module configurable
> +    # https://gitlab.gnome.org/GNOME/gnome-keyring/-/merge_requests/40
> +    ./pam-components-config.patch
> +    ./fix-warnings.patch

```suggestion
    (fetchpatch2 {
      name = "pam-components-config.patch";
      url = "https://gitlab.gnome.org/GNOME/gnome-keyring/-/commit/821edabbcc783a8e9c26743279b4e0b4ce332128.patch";
      hash = "sha256-UNjDGHtFFDdnGLhxAGe9A5keTSEd7XIBaVNjwUHpNb0=";
    })
    (fetchpatch2 {
      name = "fix-warnings.patch";
      url = "https://gitlab.gnome.org/GNOME/gnome-keyring/-/commit/2bdd3748867d009702285d9876954e32923d155a.patch";
      hash = "sha256-ZvSHbe9Zbvh3fdMDElfFxKwspOz/etsQpL6caKsbSgA=";
    })
```
