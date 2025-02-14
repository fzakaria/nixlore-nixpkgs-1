From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwerty-fr: fix xbd support.
Date: Fri, 14 Feb 2025 10:16:04 +0000
Message-ID: <381998.rc1955898516@nixpkgs.nixlore.dev>
In-Reply-To: <381998.patch.e9c2fbdae15e@nixpkgs.nixlore.dev>
References: <381998@nixpkgs.nixlore.dev> <381998.patch.e9c2fbdae15e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381998#discussion_r1955898516
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwerty-fr/package.nix b/pkgs/by-name/qw/qwerty-fr/package.nix
> @@ -15,9 +16,38 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +          </configItem>
> +        </layout>
> +      </layoutList>
> +    </xkbConfigRegistry>
> +  '';
> +
>    installPhase = ''
>      mkdir -p $out/share/X11/xkb/symbols

And while we're here, let's fix the missing hooks:

```suggestion
    runHook preInstall

    mkdir -p $out/share/X11/xkb/symbols
```
