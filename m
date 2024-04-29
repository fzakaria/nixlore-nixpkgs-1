From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marwaita-x: init at 0.8.1
Date: Mon, 29 Apr 2024 18:32:52 +0000
Message-ID: <307757.rc1583558713@nixpkgs.nixlore.dev>
In-Reply-To: <307757.patch.76c2ac90accc@nixpkgs.nixlore.dev>
References: <307757@nixpkgs.nixlore.dev> <307757.patch.76c2ac90accc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307757#discussion_r1583558713
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marwaita-x/package.nix b/pkgs/by-name/ma/marwaita-x/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/themes
> +    cp -a Marwaita* $out/share/themes
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = gitUpdater { };

```suggestion
  passthru.updateScript = nix-update-script { };
```

Maybe?
