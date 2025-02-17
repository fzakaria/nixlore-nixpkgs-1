From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icingaweb2: include schema dir in $out/
Date: Mon, 17 Feb 2025 16:07:21 +0000
Message-ID: <380065.rc1958482111@nixpkgs.nixlore.dev>
In-Reply-To: <380065.rc1957838373@nixpkgs.nixlore.dev>
References: <380065@nixpkgs.nixlore.dev> <380065.rc1957838373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380065#discussion_r1958482111
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/icingaweb2/default.nix b/pkgs/servers/icingaweb2/default.nix
> @@ -23,7 +23,7 @@ stdenvNoCC.mkDerivation rec {
>    installPhase = ''
>      mkdir -p $out/share
>      cp -ra application bin etc library modules public $out
> -    cp -ra doc $out/share
> +    cp -ra doc schema $out/share

Yes... and sometimes the PHP application presents you a stacktrace in a dashlet (out of the box) because a hook doesn't find its schema. 🤷‍♂️
