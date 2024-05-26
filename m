From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: improve desktop support
Date: Sun, 26 May 2024 11:14:09 +0000
Message-ID: <314779.rc1615162712@nixpkgs.nixlore.dev>
In-Reply-To: <314779.patch.27f69fa93e48@nixpkgs.nixlore.dev>
References: <314779@nixpkgs.nixlore.dev> <314779.patch.27f69fa93e48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314779#discussion_r1615162712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -178,15 +191,13 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
> -      res=$(basename "$f" ".png" | cut -d"_" -f3 | cut -d"x" -f1-2)
> -      mkdir -pv "$out/share/icons/hicolor/$res/apps"
> -      mv "$f" "$out/share/icons/hicolor/$res/apps/ghidra.png"
> +    for f in Ghidra/Framework/Gui/src/main/resources/images/GhidraIcon*.png; do
> +      res=$(basename "$f" ".png" | cut -d"_" -f3 | cut -c11-)
> +      install -Dm444 "$f" "$out/share/icons/hicolor/''${res}x''${res}/apps/ghidra.png"
>      done;
> +    # improved macOS icon support

Isn't this the Linux path for icons?
