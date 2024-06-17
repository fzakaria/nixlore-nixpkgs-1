From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nekoray: macos support
Date: Mon, 17 Jun 2024 10:15:46 +0000
Message-ID: <319825.rc1642571153@nixpkgs.nixlore.dev>
In-Reply-To: <319825.patch.f206ae9ad255@nixpkgs.nixlore.dev>
References: <319825@nixpkgs.nixlore.dev> <319825.patch.f206ae9ad255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319825#discussion_r1642571153
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
> @@ -110,22 +111,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      mkdir -p "$out/bin"
> +      ln -s "$out/share/nekoray/nekoray" "$out/bin"
> +      install -Dm644 "$src/res/public/nekoray.png" "$out/share/icons/hicolor/256x256/apps/nekoray.png"
> +    '' else ''
> +      install_dir="$out/Applications/nekoray.app/Contents/MacOS"
> +
> +      mkdir -p $out/Applications
> +      cp -r nekoray.app $out/Applications

Maybe we could also symlink the main executable back into $out/bin, since `nix run` will try to run the executable from there.

*(If the symlinking breaks it, try to use `makeWrapper` instead)*
