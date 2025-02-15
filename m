From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ftb-app: init at 1.27.2
Date: Sat, 15 Feb 2025 21:25:36 +0000
Message-ID: <382405.rc1957193910@nixpkgs.nixlore.dev>
In-Reply-To: <382405.patch.ee4f1a853f12@nixpkgs.nixlore.dev>
References: <382405@nixpkgs.nixlore.dev> <382405.patch.ee4f1a853f12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382405#discussion_r1957193910
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ft/ftb-app/package.nix b/pkgs/by-name/ft/ftb-app/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      comment = "Feed the Beast desktop app";
> +      categories = ["Game"];
> +    };
> +
> +    extraInstallCommands = ''
> +      mkdir -p $out/share/applications
> +      cp ${desktopItem}/share/applications/* $out/share/applications/
> +    '';

Instead of using `desktopItem` and `rec`, do this instead:

```suggestion
  };
  
  appimageContents = appimageTools.extractType2 { inherit pname src version; };
in
  appimageTools.wrapType2 {
    inherit pname src version;
    
    extraInstallCommands = ''
      for size in 16x16 32x32 48x48 64x64 128x128 256x256 512x512; do
        install -Dm644 ${appimageContents}/usr/share/icons/hicolor/$size/apps/ftb-app.png \
          $out/share/icons/hicolor/$size/apps/ftb-app.png
      done
      
      install -Dm644 ${appimageContents}/ftb-app.desktop \
        $out/share/applications/ftb-app.desktop
      substituteInPlace $out/share/applications/ftb-app.desktop \
        --replace-fail 'Exec=AppRun' 'Exec=${placeholder "out"}/bin/ftb-app'
    '';
```

It installs the desktop item from the appimage and also the application icons
