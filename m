From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creality-print: init at 4.3.7
Date: Thu, 09 May 2024 23:31:32 +0000
Message-ID: <308854.rc1596096898@nixpkgs.nixlore.dev>
In-Reply-To: <308854.patch.61775cb455f7@nixpkgs.nixlore.dev>
References: <308854@nixpkgs.nixlore.dev> <308854.patch.61775cb455f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308854#discussion_r1596096898
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/creality-print/package.nix b/pkgs/by-name/cr/creality-print/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p "$out/Applications/Creality Print.app"
> +      cp -R . "$out/Applications/Creality Print.app"
> +      runHook postInstall
> +    '';
> +    inherit meta;
> +  };

```suggestion
  linuxDerivation = appimageTools.wrapType2 {
    inherit pname version src;
    desktopItems = [
      (makeDesktopItem {
        name = pname;
        exec = pname;
        terminal = false;
        desktopName = "Creality Print";
        comment = meta.description;
        categories = [ "Utility" ];
      })
    ];
    inherit meta;
  };

  darwinDerivation = stdenv.mkDerivation {
    inherit pname version src;
    nativeBuildInputs = [ undmg ];
    sourceRoot = "Creality Print.app";
    installPhase = ''
      runHook preInstall
      mkdir -p "$out/Applications/Creality Print.app"
      cp -R . "$out/Applications/Creality Print.app"
      runHook postInstall
    '';
    inherit meta;
  };

  meta = {
    changelog = "https://github.com/CrealityOfficial/CrealityPrint/blob/v${versionChangelog}/README.md";
    description = "Creality 3D Printing Slicing Software";
    homepage = "https://www.creality.com";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [ afresquet ];
  };
```
