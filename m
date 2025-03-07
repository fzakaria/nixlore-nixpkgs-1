From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.uniemoji: 0.6.0 -> 0.7.0
Date: Fri, 07 Mar 2025 21:49:08 +0000
Message-ID: <384143.rc1985754636@nixpkgs.nixlore.dev>
In-Reply-To: <384143.patch.393d81ae24e7@nixpkgs.nixlore.dev>
References: <384143@nixpkgs.nixlore.dev> <384143.patch.393d81ae24e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384143#discussion_r1985754636
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-uniemoji/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-uniemoji/default.nix
> @@ -52,18 +52,21 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postFixup = ''
> -    wrapGApp $out/share/ibus-uniemoji/uniemoji.py
> +    substituteInPlace $out/share/ibus-uniemoji/ibus.py \
> +      --replace-fail "#!/usr/bin/env python3" "#!${python.interpreter}"

Please use `patchShebangs`
