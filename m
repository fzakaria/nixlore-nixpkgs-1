From: "manipuladordedados" <manipuladordedados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emilua: 0.6.0 -> 0.7.2
Date: Tue, 30 Apr 2024 00:21:14 +0000
Message-ID: <306648.rc1583975535@nixpkgs.nixlore.dev>
In-Reply-To: <306648.rc1581979722@nixpkgs.nixlore.dev>
References: <306648@nixpkgs.nixlore.dev> <306648.rc1581979722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306648#discussion_r1583975535
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
> @@ -90,12 +92,16 @@ stdenv.mkDerivation rec {
>      cp "packagefiles/trial.protocol/meson.build" "trial-protocol/"
>      popd
>  
> -    substituteInPlace src/emilua_gperf.awk  --replace '#!/usr/bin/env -S gawk --file' '#!${gawk}/bin/gawk -f'
> +    substituteInPlace src/emilua_gperf.awk  --replace '#!/usr/bin/env -S gawk --file' '#!${lib.getExe gawk} -f'
> +  '';

Oh, i think i understand, but what the problem with the gstreamer method? other packages use it and works just fine.
