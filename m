From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx5-nord: init at unstable-2021-07-27, fcitx5-material-color: init at 0.2.1
Date: Wed, 25 Oct 2023 11:25:54 +0000
Message-ID: <263319.rc1371575893@nixpkgs.nixlore.dev>
In-Reply-To: <263319.patch.8a9d735e425f@nixpkgs.nixlore.dev>
References: <263319@nixpkgs.nixlore.dev> <263319.patch.8a9d735e425f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263319#discussion_r1371575893
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-material-color/package.nix b/pkgs/by-name/fc/fcitx5-material-color/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +      ln -sv ../../../$pname/radio.png $out/share/fcitx5/themes/$_variant_name/
> +      install -Dm644 theme-$_variant.conf $out/share/fcitx5/themes/$_variant_name/theme.conf
> +      sed -i "s/^Name=.*/Name=$_variant_name/" $out/share/fcitx5/themes/$_variant_name/theme.conf
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "一款使用Material Design 配色的 fcitx5 皮肤，喜欢的话给个 star 吧 ヾ(≧へ≦)〃 😉";

Maybe use a more brief description? I'm not sure if it could contain CJK characters or emoji, it may not display correctly with some users.

About requirements: <https://nixos.org/manual/nixpkgs/stable/#var-meta-description>
