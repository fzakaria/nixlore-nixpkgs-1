From: "janvogt" <janvogt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: check for existence of dylib dir before find
Date: Mon, 09 Jun 2025 14:02:24 +0000
Message-ID: <414242.rc2135785142@nixpkgs.nixlore.dev>
In-Reply-To: <414242.patch.242e1bd4e52a@nixpkgs.nixlore.dev>
References: <414242@nixpkgs.nixlore.dev> <414242.patch.242e1bd4e52a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414242#discussion_r2135785142
X-GitHub-Login: janvogt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -160,7 +160,9 @@ else
>            fi
>  
>            for d in $(grep -Poz "dynamic-library-dirs:\s*\K .+\n" $packageConfDir/*|awk '{print $2}'|sort -u); do
> -            find "$d" -name '*.dylib' -exec ln -s {} "$dynamicLinksDir" \;
> +            if [[ -d "$d" ]]; then
> +              find "$d" -name '*.dylib' -exec ln -s {} "$dynamicLinksDir" \;
> +            fi
>            done

```suggestion
```
Our (@endgame and me) experiments indicate that all this is conceptually a noop. So I would suggest just deleting these lines. We're both no maintainers, though - so take this suggestion with a grain of salt.
