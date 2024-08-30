From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argyllcms: refactor and fix build on darwin
Date: Fri, 30 Aug 2024 15:18:23 +0000
Message-ID: <327321.rc1738913155@nixpkgs.nixlore.dev>
In-Reply-To: <327321.rc1684075671@nixpkgs.nixlore.dev>
References: <327321@nixpkgs.nixlore.dev> <327321.rc1684075671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327321#discussion_r1738913155
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/argyllcms/default.nix b/pkgs/tools/graphics/argyllcms/default.nix
> @@ -25,109 +101,60 @@ stdenv.mkDerivation rec {
> [...]
> -    cp -v usb/55-Argyll.rules $out/etc/udev/rules.d/
> -
>      sed -i -e 's/^CREATED .*/CREATED "'"$(date -d @$SOURCE_DATE_EPOCH)"'"/g' $out/share/argyllcms/RefMediumGamut.gam
>  
> +    ${lib.optionalString stdenv.isLinux ''
> +      install -Dm444 udev-rules/55-Argyll.rules $out/etc/udev/rules.d/55-Argyll.rules
> +    ''}
>    '';

@afh, is there anything else you'd like to see addressed here?
