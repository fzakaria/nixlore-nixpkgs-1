From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scmutils: init at 20230902
Date: Sat, 02 Nov 2024 14:23:11 +0000
Message-ID: <340184.rc1826578343@nixpkgs.nixlore.dev>
In-Reply-To: <340184.patch.f257eded3e1c@nixpkgs.nixlore.dev>
References: <340184@nixpkgs.nixlore.dev> <340184.patch.f257eded3e1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340184#discussion_r1826578343
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scmutils/package.nix b/pkgs/by-name/sc/scmutils/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  buildPhase = ''
> +    echo '(load "compile")' | mit-scheme --no-init-file --batch-mode --interactive
> +    echo '(load "load") (disk-save "edwin-mechanics.com")' | mit-scheme --no-init-file --batch-mode --interactive
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p "$out/lib/mit-scheme/" "$out/share/scmutils" "$out/bin"

```suggestion
    runHook preInstall
    mkdir -p "$out/lib/mit-scheme/" "$out/share/scmutils" "$out/bin"
```
