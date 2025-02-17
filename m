From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icingaweb2: include schema dir in $out/
Date: Mon, 17 Feb 2025 08:52:48 +0000
Message-ID: <380065.rc1957838373@nixpkgs.nixlore.dev>
In-Reply-To: <380065.patch.f7c74c9b197d@nixpkgs.nixlore.dev>
References: <380065@nixpkgs.nixlore.dev> <380065.patch.f7c74c9b197d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380065#discussion_r1957838373
X-GitHub-Login: oxzi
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

How about creating a [split package](https://nixos.org/manual/nixpkgs/stable/#chap-multiple-output) instead? Sometimes, you don't want to have the docs or the schema.
