From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cozette: add .psf
Date: Sun, 15 Sep 2024 09:37:35 +0000
Message-ID: <301440.rc1760007214@nixpkgs.nixlore.dev>
In-Reply-To: <301440.patch.01dac7c62c87@nixpkgs.nixlore.dev>
References: <301440@nixpkgs.nixlore.dev> <301440.patch.01dac7c62c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301440#discussion_r1760007214
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/cozette/default.nix b/pkgs/data/fonts/cozette/default.nix
> @@ -9,16 +9,22 @@ stdenvNoCC.mkDerivation rec {
> [...]
>      install -Dm644 *.otf -t $out/share/fonts/opentype
>      install -Dm644 *.bdf -t $out/share/fonts/misc
>      install -Dm644 *.otb -t $out/share/fonts/misc
> +    install -Dm644 *.fnt -t $out/share/fonts/misc
>      install -Dm644 *.woff -t $out/share/fonts/woff
>      install -Dm644 *.woff2 -t $out/share/fonts/woff2
>  
> +    for f in *.fnt; do fnt2psf $f $(basename -- $f .fnt).psf; done

>After some experimenting, it seems that the provided .psf doesn't work with the virtual console
>bdf2psf or fnt2psf

Personally I'm using cozette 1.25.1 and the distributing psf fonts like [this](https://github.com/kachick/dotfiles/blob/4ee60d768f7aaff44d1c9b431cf632966d08a4fb/pkgs/cozette/default.nix#L29).

Compared with ls and https://github.com/ideras/PSFEditor, this generating psf only having few characters, is this intentional behavior?

## This PR

Having a part of glyphs

```console
> ls -alh /nix/store/p4amp57cclv9xbp49dzac6djzsvz2psy-cozette-1.23.2/share/consolefonts
total 28K
dr-xr-xr-x 2 root root 4.0K  1月  1  1970 .
dr-xr-xr-x 4 root root 4.0K  1月  1  1970 ..
-r--r--r-- 1 root root 3.9K  1月  1  1970 cozette.psf
-r--r--r-- 1 root root  14K  1月  1  1970 cozette_hidpi.psf
```

![image](https://github.com/user-attachments/assets/b520095e-f88c-47be-8980-4c2c5471b4f0)

## I'm using

> ls -alh result/share/consolefonts/
total 488K
dr-xr-xr-x 2 root root 4.0K  1月  1  1970 .
dr-xr-xr-x 4 root root 4.0K  1月  1  1970 ..
-r--r--r-- 1 root root 103K  1月  1  1970 cozette.psf
-r--r--r-- 1 root root 374K  1月  1  1970 cozette_hidpi.psf

![image](https://github.com/user-attachments/assets/6662da99-d061-45fb-a62f-1aaf7ea2c1c7)

---

As I understand it for converting tools, bdf2psf assumes PSF should be 256/512 glyphs. https://manpages.debian.org/testing/bdf2psf/bdf2psf.1.en.html

Anyway I can't correctly display Japanese when I run `curl -sL https://raw.githubusercontent.com/slavfox/Cozette/4ae50b491e0a58f629b26e96897cd3f6393f0227/img/sample.txt` in Linux VT console
