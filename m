From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-relay-typefaces: init at 2025-03-20, subsumes kreative-square-fonts
Date: Sat, 10 May 2025 05:16:37 +0000
Message-ID: <399148.rc2082843715@nixpkgs.nixlore.dev>
In-Reply-To: <399148.rc2072563539@nixpkgs.nixlore.dev>
References: <399148@nixpkgs.nixlore.dev> <399148.rc2072563539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399148#discussion_r2082843715
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15645,6 +15645,13 @@ with pkgs;
>      vm = callPackage ../applications/audio/open-music-kontrollers/vm.nix { };
>    };
>  
> +  inherit (callPackages ../data/fonts/open-relay { })
> +    constructium
> +    fairfax
> +    fairfax-hd
> +    kreative-square

Other top-level nested things are like `ocamlPackages`, `gnomeExtension`, `linuxKernel`, `libsForQt5`, where 4 fonts seems a bit out of place—tho `lohit-fonts` + `mplus-outline-fonts` are there.

---

If I were a Nixpkgs maintainer, I would personally like to see `fonts` in its own attrset like the aforementioned `ocamlPackages` since there is a lot of names used just for fonts & fonts, while being software, generally tend to ship as is versus the from-source build approach (tho I would venture to guess Google Fonts requiring a repository with the prebuilt font has something to do with that). It would also make certain operations easier since you could do `with pkgs.fonts; …` or have the system font setups take a callback with the fonts (such as `{ fonts.packages = (fonts: with fonts; [ roboto ]); }`).
