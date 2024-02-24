From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kchat: init at 2.4.0
Date: Sat, 24 Feb 2024 12:33:07 +0000
Message-ID: <289983.rc1501442540@nixpkgs.nixlore.dev>
In-Reply-To: <289983.patch.597a204ef75a@nixpkgs.nixlore.dev>
References: <289983@nixpkgs.nixlore.dev> <289983.patch.597a204ef75a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289983#discussion_r1501442540
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kchat/package.nix b/pkgs/by-name/kc/kchat/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    ''
> +      mkdir -p "$out/share/applications"
> +      mkdir -p "$out/share/lib/kchat"
> +      cp -r ${contents}/{locales,resources} "$out/share/lib/kchat"
> +      cp -r ${contents}/usr/* "$out"
> +      cp "${contents}/kchat-desktop.desktop" "$out/share/applications/"
> +      mv "$out/bin/kchat-${version}" "$out/bin/kchat"
> +      substituteInPlace $out/share/applications/kchat-desktop.desktop --replace 'Exec=AppRun' 'Exec=kchat'

```suggestion
      mv "$out/bin/kchat-${version}" "$out/bin/${meta.mainProgram}"
      substituteInPlace $out/share/applications/kchat-desktop.desktop --replace 'Exec=AppRun' 'Exec=${meta.mainProgram}'
```
