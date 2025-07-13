From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rollo-x1038: init at 1.8.4
Date: Sun, 13 Jul 2025 16:50:27 +0000
Message-ID: <424852.rc2203463465@nixpkgs.nixlore.dev>
In-Reply-To: <424852.patch.de755158d93d@nixpkgs.nixlore.dev>
References: <424852@nixpkgs.nixlore.dev> <424852.patch.de755158d93d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424852#discussion_r2203463465
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rollo-x1038/package.nix b/pkgs/by-name/ro/rollo-x1038/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    cups
> +  ];
> +  installPhase = ''
> +    install -d -m 755 $out/lib/cups/filter
> +    install -c -m 755 rastertorollo $out/lib/cups/filter
> +    install -d -m 755 $out/share/cups/model
> +    install -c -m 644 rollo-x1038.ppd $out/share/cups/model
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    install -Dm755 rastertorollo -t $out/lib/cups/filter
    install -Dm644 rollo-x1038.ppd -t $out/share/cups/model

    runHook postInstall
  '';
```
1. Phases must remain adjustable (hence `runHook`)
2. These commands can be trimmed to just two
