From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-gtk-theme: init at 0-unstable-2024-07-22
Date: Wed, 24 Jul 2024 02:42:25 +0000
Message-ID: <327431.rc1689034791@nixpkgs.nixlore.dev>
In-Reply-To: <327431.patch.0d1c5ff307c2@nixpkgs.nixlore.dev>
References: <327431@nixpkgs.nixlore.dev> <327431.patch.0d1c5ff307c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327431#discussion_r1689034791
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-gtk-theme/package.nix b/pkgs/by-name/ma/matrix-gtk-theme/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +      ${lib.optionalString (iconVariants != [ ]) ''
> +        mkdir -p $out/share/icons
> +        cp -a ${toString (map (v: "Matrix-${v}") iconVariants)} $out/share/icons/
> +      ''}
> +      runHook postInstall
> +    '';
> +
> +    meta = with lib; {

remove `with lib;` here and prepend the needed components with `lib.` as appropiate
