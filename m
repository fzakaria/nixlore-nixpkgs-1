From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudic: init at 13.5.2
Date: Thu, 27 Jun 2024 11:28:34 +0000
Message-ID: <322461.rc1656967233@nixpkgs.nixlore.dev>
In-Reply-To: <322461.patch.3b9f4e913bed@nixpkgs.nixlore.dev>
References: <322461@nixpkgs.nixlore.dev> <322461.patch.3b9f4e913bed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322461#discussion_r1656967233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    # Build Wrapper
> +    makeWrapper $out/share/eusoft-eudic/eudic $out/bin/eudic \
> +      --argv0 "eudic" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}"
> +
> +    install -D -m 444 $out/share/applications/eusoft-eudic.desktop -t $out/bin
> +
> +    runHook postInstall

```suggestion
    runHook postInstall
```
desktop files to not belong there
