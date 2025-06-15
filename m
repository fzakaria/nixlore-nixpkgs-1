From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtpass: fix darwin output
Date: Sun, 15 Jun 2025 10:41:24 +0000
Message-ID: <416886.rc2147523229@nixpkgs.nixlore.dev>
In-Reply-To: <416886.patch.4dd107af08fd@nixpkgs.nixlore.dev>
References: <416886@nixpkgs.nixlore.dev> <416886.patch.4dd107af08fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416886#discussion_r2147523229
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qtpass/default.nix b/pkgs/applications/misc/qtpass/default.nix
> @@ -60,6 +62,14 @@ stdenv.mkDerivation rec {
>      }"
>    ];
>  
> +  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    runHook preInstall
> +    mkdir -p $out/Applications
> +    cp -r main/QtPass.app $out/Applications
> +    makeWrapper $out/Applications/QtPass.app/Contents/MacOS/QtPass $out/bin/qtpass

```suggestion
    makeWrapper $out/Applications/QtPass.app/Contents/MacOS/QtPass $out/bin/qtpass ''${qtWrapperArgs[@]}
```

and `dontWrapQtApps = stdenv.hostPlatform.isDarwin;`
