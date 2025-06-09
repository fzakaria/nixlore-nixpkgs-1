From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turnon: 2.6.3 -> 2.7.4
Date: Mon, 09 Jun 2025 14:03:20 +0000
Message-ID: <412512.rc2135786758@nixpkgs.nixlore.dev>
In-Reply-To: <412512.patch.b2883552a7dc@nixpkgs.nixlore.dev>
References: <412512@nixpkgs.nixlore.dev> <412512.patch.b2883552a7dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412512#discussion_r2135786758
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turnon/package.nix b/pkgs/by-name/tu/turnon/package.nix
> @@ -49,20 +51,18 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  postInstall =
> -    # The build.rs compiles the settings schema and writes the compiled file next to the .xml file.
> -    # This copies the compiled file to a path that can be detected by gsettings-desktop-schemas
> -    ''
> -      mkdir -p "$out/share/glib-2.0/schemas"
> -      cp "schemas/gschemas.compiled" "$out/share/glib-2.0/schemas"
> -    '';
> +  installPhase = ''

(Don't forget `runHook` otherwise!)
