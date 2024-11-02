From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scmutils: init at 20230902
Date: Sat, 02 Nov 2024 14:23:21 +0000
Message-ID: <340184.rc1826578373@nixpkgs.nixlore.dev>
In-Reply-To: <340184.patch.f257eded3e1c@nixpkgs.nixlore.dev>
References: <340184@nixpkgs.nixlore.dev> <340184.patch.f257eded3e1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340184#discussion_r1826578373
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scmutils/package.nix b/pkgs/by-name/sc/scmutils/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    # Convenience script to load the band
> +    declare -r CMD="exec ${mitschemeX11}/bin/mit-scheme --band $out/lib/mit-scheme/edwin-mechanics.com"
> +    echo "#!$SHELL" > $out/bin/scmutils
> +    echo "$CMD" "\"\$@\"" >> $out/bin/scmutils
> +    echo "#!$SHELL" > $out/bin/edwin-scmutils
> +    echo "$CMD" "--edit" "\"\$@\"" >> $out/bin/edwin-scmutils
> +    chmod uog+rx "$out/bin/scmutils" "$out/bin/edwin-scmutils"
> +    ln -r -s "$out/bin/edwin-scmutils" "$out/bin/mechanics"

```suggestion
    ln -r -s "$out/bin/edwin-scmutils" "$out/bin/mechanics"
    runHook postInstall
```
