From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argyllcms: refactor and fix build on darwin
Date: Fri, 19 Jul 2024 10:07:41 +0000
Message-ID: <327321.rc1684159860@nixpkgs.nixlore.dev>
In-Reply-To: <327321.rc1684075671@nixpkgs.nixlore.dev>
References: <327321@nixpkgs.nixlore.dev> <327321.rc1684075671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327321#discussion_r1684159860
X-GitHub-Login: afh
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

Thanks for the feedback, @zaninime, all valid points.

Re 1.:
At times I find working in phases helpful for larger PRs.

Re 2.:
The given suggestions are just that: suggestions. From my point of view PR authors can disagree with the suggestions, provide arguments against them to convince reviewers why things should be as proposed, and choose to accept or disregard suggestions 🙂 

Re 3.:
That's fair; thanks for providing additional and helpful context. The `${lib.optionalString …}` interpolation is something I haven't come across yet, so that's probably why I was a bit surprised to see it, proposed a syntax that to me appeared more common in nixpkgs.
