From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-black-colors: init at 0-unstable-2020-12-17
Date: Sun, 28 Jan 2024 18:40:15 +0000
Message-ID: <284580.rc1468917244@nixpkgs.nixlore.dev>
In-Reply-To: <284580.rc1468909205@nixpkgs.nixlore.dev>
References: <284580@nixpkgs.nixlore.dev> <284580.rc1468909205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284580#discussion_r1468917244
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-black-colors/package.nix b/pkgs/by-name/ma/material-black-colors/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    mkdir -p $out/share/icons
> +    ${if colorVariants != [] then ''
> +    name= cp -r \
> +      ${lib.optionalString (colorVariants != []) toString colorVariants} \
> +      $out/share/icons/
> +    ''
> +    else ''
> +      cp -rf MB-Blueberry-Suru-GLOW MB-Cherry-Suru-GLOW MB-Lime-Suru-GLOW MB-Mango-Suru-GLOW MB-Pistachio-Suru-GLOW MB-Plum-Suru-GLOW Material-Black-Blueberry-Numix-FLAT Material-Black-Blueberry-Numix Material-Black-Blueberry-Suru Material-Black-Cherry-Numix-FLAT Material-Black-Cherry-Numix Material-Black-Cherry-Suru Material-Black-Lime-Numix-FLAT Material-Black-Lime-Numix Material-Black-Lime-Suru Material-Black-Mango-Numix-FLAT Material-Black-Mango-Numix Material-Black-Mango-Suru Material-Black-Pistachio-Numix-FLAT Material-Black-Pistachio-Numix Material-Black-Pistachio-Suru Material-Black-Plum-Numix-FLAT Material-Black-Plum-Numix Material-Black-Plum-Suru $out/share/icons/

@SuperSandro2000 what about this solution?
```nix
{ lib
, stdenvNoCC
, fetchFromGitHub
, colorVariants ? []
}:

let
  pname = "material-black-colors";
  colorVariantList = [
    "MB-Blueberry-Suru-GLOW"
    "MB-Cherry-Suru-GLOW"
    "MB-Lime-Suru-GLOW"
    "MB-Mango-Suru-GLOW"
    "MB-Pistachio-Suru-GLOW"
    "MB-Plum-Suru-GLOW"
    "Material-Black-Blueberry-Numix-FLAT"
    "Material-Black-Blueberry-Numix"
    "Material-Black-Blueberry-Suru"
    "Material-Black-Cherry-Numix-FLAT"
    "Material-Black-Cherry-Numix"
    "Material-Black-Cherry-Suru"
    "Material-Black-Lime-Numix-FLAT"
    "Material-Black-Lime-Numix"
    "Material-Black-Lime-Suru"
    "Material-Black-Mango-Numix-FLAT"
    "Material-Black-Mango-Numix"
    "Material-Black-Mango-Suru"
    "Material-Black-Pistachio-Numix-FLAT"
    "Material-Black-Pistachio-Numix"
    "Material-Black-Pistachio-Suru"
    "Material-Black-Plum-Numix-FLAT"
    "Material-Black-Plum-Numix"
    "Material-Black-Plum-Suru"
  ];

in
lib.checkListOfEnum "${pname}: color variants" colorVariantList colorVariants

stdenvNoCC.mkDerivation rec {
  inherit pname;
  version = "unstable-2020-12-17";

  src = fetchFromGitHub {
    owner = "rtlewis88";
    repo = "rtl88-Themes";
    rev = "3864d851aac7f4e76cf23717aee104de234aef74";
    hash = "sha256-BUJMd6Ltq16/HqqDbB5VDGIRSzLivXxNYZPT9sd6oTI=";
  };

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/icons
    ${if colorVariants != [] then ''
    name= cp -r \
      ${lib.optionalString (colorVariants != []) toString colorVariants} \
      $out/share/icons/
    ''
    else ''
      cp -rf ${lib.concatStringsSep " " colorVariantList} $out/share/icons/
    ''}
    runHook postInstall
  '';

  meta = with lib; {
    description = "Material Black Colors icons";
    homepage = "https://github.com/rtlewis88/rtl88-Themes/tree/material-black-COLORS";
    maintainers = with maintainers; [ d3vil0p3r ];
    platforms = platforms.all;
    license = licenses.gpl3Plus;
  };
}
```
