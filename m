From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pineflash: init at 0.5.5
Date: Wed, 22 Jan 2025 19:45:26 +0000
Message-ID: <369458.rc1925874398@nixpkgs.nixlore.dev>
In-Reply-To: <369458.patch.06489c0fa2b6@nixpkgs.nixlore.dev>
References: <369458@nixpkgs.nixlore.dev> <369458.patch.06489c0fa2b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369458#discussion_r1925874398
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pineflash/package.nix b/pkgs/by-name/pi/pineflash/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p "$out/share/applications"
> +    cp ./assets/Pineflash.desktop "$out/share/applications/Pineflash.desktop"
> +    mkdir -p "$out/share/pixmaps"
> +    cp ./assets/pine64logo.png "$out/share/pixmaps/pine64logo.png"
> +  '';
> +

```suggestion
  '';
  
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;
  
  passthru = {
    updateScript = nix-update-script { };
  };

```
