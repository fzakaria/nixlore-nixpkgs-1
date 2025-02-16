From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: fix static
Date: Sun, 16 Feb 2025 20:40:58 +0000
Message-ID: <382627.rc1957409770@nixpkgs.nixlore.dev>
In-Reply-To: <382627.patch.6416fc5865df@nixpkgs.nixlore.dev>
References: <382627@nixpkgs.nixlore.dev> <382627.patch.6416fc5865df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382627#discussion_r1957409770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/malcontent/default.nix b/pkgs/development/libraries/malcontent/default.nix
> @@ -101,6 +101,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://gitlab.freedesktop.org/pwithnall/malcontent";
>      license = licenses.lgpl21Plus;
>      maintainers = with maintainers; [ jtojnar ];
> -    platforms = platforms.unix;
> +    inherit (polkit.meta) platforms badPlatforms;

I am not sure how related this project to polkit is.

```suggestion
    platforms = platforms.linux;
    badPlatforms = [
      # mandatory libpolkit-gobject shared library
      lib.systems.inspect.platformPatterns.isStatic
    ];
```
Is the comment still correct?
