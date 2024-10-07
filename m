From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] antora-lunr-extension: init at 1.0.0-alpha.8
Date: Mon, 07 Oct 2024 17:36:36 +0000
Message-ID: <332341.rc1790627603@nixpkgs.nixlore.dev>
In-Reply-To: <332341.patch.c5f5cc355f8b@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev> <332341.patch.c5f5cc355f8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341#discussion_r1790627603
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antora-ui-default/package.nix b/pkgs/by-name/an/antora-ui-default/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    hash = "sha256-q2FwkwzjanxTIxjMpCyMpzPt782uYZiWVdZ7Eev79oM=";
> +    owner = "trueNAHO";
> +    repo = "antora-ui-default";
> +    rev = "83bf9bf5f22a6dee397f8b089eb0315c14a278b5";
> +  };
> +in
> +stdenvNoCC.mkDerivation {
> +  installPhase = ''install --mode 755 -D "$src/ui-bundle.zip" "$out"'';

The typical "structure" of a derivation from top-to-bottom is pname, version, src, patches, build, check, install, meta.

Just for humans. What you have is fine, but I do like that general structure used in other derivations.
