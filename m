From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emilua: refactor
Date: Fri, 26 Jan 2024 21:55:24 +0000
Message-ID: <283805.rc1468183498@nixpkgs.nixlore.dev>
In-Reply-To: <283805.patch.fa96c0808ad3@nixpkgs.nixlore.dev>
References: <283805@nixpkgs.nixlore.dev> <283805.patch.fa96c0808ad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283805#discussion_r1468183498
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
> @@ -93,6 +95,12 @@ stdenv.mkDerivation rec {
>      substituteInPlace src/emilua_gperf.awk  --replace '#!/usr/bin/env -S gawk --file' '#!${gawk}/bin/gawk -f'
>    '';
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/emilua --run 'export EMILUA_PATH=$EMILUA_PATH''${EMILUA_PATH:+:}$(unset _tmp; for profile in $NIX_PROFILES; do _tmp="$profile/lib/emilua-0.6''${_tmp:+:}$_tmp"; done; printf '%s' "$_tmp")'

```suggestion
    wrapProgram $out/bin/emilua \
      --run 'export EMILUA_PATH=$EMILUA_PATH''${EMILUA_PATH:+:}$(unset _tmp; for profile in $NIX_PROFILES; do _tmp="$profile/lib/emilua-0.6''${_tmp:+:}$_tmp"; done; printf '%s' "$_tmp")'
```

P.S.:  why?
