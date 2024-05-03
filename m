From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: add wrapGAppsHook3 to fix file dialog
Date: Fri, 03 May 2024 17:18:36 +0000
Message-ID: <308757.rc1589498793@nixpkgs.nixlore.dev>
In-Reply-To: <308757.patch.6f2c15210873@nixpkgs.nixlore.dev>
References: <308757@nixpkgs.nixlore.dev> <308757.patch.6f2c15210873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308757#discussion_r1589498793
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mixxx/default.nix b/pkgs/applications/audio/mixxx/default.nix
> @@ -118,9 +121,9 @@ mkDerivation rec {
>      wavpack
>    ];
>  
> -  qtWrapperArgs = [
> -    "--set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive"
> -  ];
> +  preFixup=''
> +    qtWrapperArgs+=(--set LOCALE_ARCHIVE $glibcLocales/lib/locale/locale-archive ''${gappsWrapperArgs[@]})

```suggestion
    qtWrapperArgs+=(--set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive ''${gappsWrapperArgs[@]})
```

It's a package, not a bash variable
