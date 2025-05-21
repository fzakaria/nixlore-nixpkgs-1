From: "alienzj" <alienzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lan-mouse: install desktop and icon file
Date: Wed, 21 May 2025 05:20:08 +0000
Message-ID: <409262.rc2099374983@nixpkgs.nixlore.dev>
In-Reply-To: <409262.patch.e340fef5de52@nixpkgs.nixlore.dev>
References: <409262@nixpkgs.nixlore.dev> <409262.patch.e340fef5de52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409262#discussion_r2099374983
X-GitHub-Login: alienzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lan-mouse/package.nix b/pkgs/by-name/la/lan-mouse/package.nix
> @@ -50,6 +51,33 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      # Install desktop files
> +      install -Dm444 *.desktop -t "$out/share/applications"
> +
> +      # Install scalable icons (if directory exists)
> +      if [ -d "lan-mouse-gtk/resources" ]; then
> +        find lan-mouse-gtk/resources -name "*.svg" -exec \
> +          install -Dm444 {} -t "$out/share/icons/hicolor/scalable/apps" \;
> +      fi

Updated.
