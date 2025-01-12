From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-adventure: init at 1.20
Date: Sun, 12 Jan 2025 19:55:43 +0000
Message-ID: <370955.rc1912525455@nixpkgs.nixlore.dev>
In-Reply-To: <370955.patch.1bd30bda6670@nixpkgs.nixlore.dev>
References: <370955@nixpkgs.nixlore.dev> <370955.patch.1bd30bda6670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370955#discussion_r1912525455
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-adventure/package.nix b/pkgs/by-name/op/open-adventure/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    cp ./advent.6 $out/share/man/man6
> +    cp ./advent.desktop $out/share/applications
> +    cp ./advent.svg $out/share/icons/hicolor/scalable/apps
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -vp "$out/bin" "$out/share/man/man6" "$out/share/applications/" "$out/share/icons/hicolor/scalable/apps"
    cp ./advent $out/bin
    cp ./advent.6 $out/share/man/man6
    cp ./advent.desktop $out/share/applications
    cp ./advent.svg $out/share/icons/hicolor/scalable/apps
    
    runHook postInstall
  '';
```

This should also use the `install` command whenever possible. I don't know the package filesystem layout to suggest an implementation.
