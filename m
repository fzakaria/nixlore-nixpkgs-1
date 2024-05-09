From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deterministic-uname: overridable platform
Date: Thu, 09 May 2024 17:31:45 +0000
Message-ID: <310385.rc1595764652@nixpkgs.nixlore.dev>
In-Reply-To: <310385@nixpkgs.nixlore.dev>
References: <310385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310385#discussion_r1595764652
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
> @@ -77,7 +77,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ gettext perlPackages.perl makeWrapper pkg-config ]
>      ++ lib.optionals withManual [ asciidoc texinfo xmlto docbook2x
> -         docbook_xsl docbook_xml_dtd_45 libxslt ];
> +         docbook_xsl docbook_xml_dtd_45 libxslt ]
> +    ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) (
> +         deterministic-uname.override { forPlatform = stdenv.hostPlatform; });

This is an example of a package that can be fixed with a host-based `deterministic-uname`.

Usually these packages don't offer any alternative way to configure the host platform: https://github.com/git/git/blob/0f3415f1f8478b05e64db11eb8aaa2915e48fef6/config.mak.uname#L7-L12

TODO: Remove this from the PR.
