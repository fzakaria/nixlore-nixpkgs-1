From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tauon: fix build, cleanup package
Date: Thu, 22 Aug 2024 20:59:50 +0000
Message-ID: <336391.rc1727807402@nixpkgs.nixlore.dev>
In-Reply-To: <336391.rc1725696706@nixpkgs.nixlore.dev>
References: <336391@nixpkgs.nixlore.dev> <336391.rc1725696706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336391#discussion_r1727807402
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tauon/default.nix b/pkgs/applications/audio/tauon/default.nix
> @@ -46,26 +46,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -
> -    substituteInPlace extra/tauonmb.desktop --replace 'Exec=/opt/tauon-music-box/tauonmb.sh' 'Exec=${placeholder "out"}/bin/tauon'
> +    substituteInPlace extra/tauonmb.desktop --replace-fail 'Exec=/opt/tauon-music-box/tauonmb.sh' 'Exec=${placeholder "out"}/bin/tauon'
>    '';
>  
>    postBuild = ''
> -    ./compile-phazor.sh
> +    bash ./compile-phazor.sh

```
compile-phazor.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/bash"
```

That's not even a valid shebang! That would explain a lot. Strange that it's not a more widespread problem in that case, though.
