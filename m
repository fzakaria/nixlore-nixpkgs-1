From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, thunderbird: enable wrapped derivations for darwin
Date: Sun, 16 Feb 2025 20:15:18 +0000
Message-ID: <377863.rc1957405046@nixpkgs.nixlore.dev>
In-Reply-To: <377863.patch.e04cba723699@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev> <377863.patch.e04cba723699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863#discussion_r1957405046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -405,25 +430,30 @@ let
> [...]
>  
>          # preparing for autoconfig
> -        mkdir -p "$out/lib/${libName}/defaults/pref"
> +      '' + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
> +        prefsDir="$libDir/defaults/pref"
> +      '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +        prefsDir="$libDir/browser/defaults/preferences"
> +      '' + ''

Should we convert this to a nix string, too?
