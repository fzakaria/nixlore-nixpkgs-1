From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elogind: fix cross
Date: Tue, 07 May 2024 10:05:37 +0000
Message-ID: <309796.rc1592166762@nixpkgs.nixlore.dev>
In-Reply-To: <309796.patch.4cd0621ea05e@nixpkgs.nixlore.dev>
References: <309796@nixpkgs.nixlore.dev> <309796.patch.4cd0621ea05e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309796#discussion_r1592166762
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/elogind/default.nix b/pkgs/applications/misc/elogind/default.nix
> @@ -47,11 +48,14 @@ stdenv.mkDerivation rec {
>      gettext
>      libxslt.bin # xsltproc
>      docbook5 docbook_xsl docbook_xsl_ns docbook_xml_dtd_42 docbook_xml_dtd_45 # needed for docbook without Internet
> -    (python3.withPackages (p: with p; [ lxml ]))  # fixes: man/meson.build:111:0: ERROR: Could not execute command "/build/source/tools/xml_helper.py".
> +
> +    # fixes: man/meson.build:111:0: ERROR: Could not execute command "/build/source/tools/xml_helper.py".
> +    python3

Isn't this redundant, given that equivalent to
```suggestion
    python3Packages.python
```

?

Or  maybe it's another splicing dark magic?
