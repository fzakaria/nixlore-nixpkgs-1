From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopeed: init at 1.5.7
Date: Wed, 26 Jun 2024 02:27:33 +0000
Message-ID: <322431.rc1653841698@nixpkgs.nixlore.dev>
In-Reply-To: <322431.patch.522265e23713@nixpkgs.nixlore.dev>
References: <322431@nixpkgs.nixlore.dev> <322431.patch.522265e23713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322431#discussion_r1653841698
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopeed/package.nix b/pkgs/by-name/go/gopeed/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    mv usr $out/usr
> +    mv opt $out
> +
> +    install -Dm644 $out/usr/share/icons/hicolor/scalable/apps/gopeed.svg -t $out/share/pixmaps
> +    ln -s $out/opt/gopeed/gopeed $out/bin/gopeed
> +
> +    runHook postInstall
> +  '';

needs zenity to open directory browsing dialogs
```suggestion
  installPhase = ''
    runHook preInstall

    mkdir $out
    mv usr/* opt -t $out

    runHook postInstall
  '';

  fixupPhase = ''
    runHook preFixup

    makeWrapper $out/opt/gopeed/gopeed $out/bin/gopeed \
      --prefix PATH : ${lib.makeBinPath [ gnome.zenity ]}

    runHook postFixup
  '';
```
