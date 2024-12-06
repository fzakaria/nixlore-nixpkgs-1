From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlline: init at 1.12
Date: Fri, 06 Dec 2024 07:49:09 +0000
Message-ID: <359236.rc1872741794@nixpkgs.nixlore.dev>
In-Reply-To: <359236.patch.abe6f1d91b14@nixpkgs.nixlore.dev>
References: <359236@nixpkgs.nixlore.dev> <359236.patch.abe6f1d91b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359236#discussion_r1872741794
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlline/package.nix b/pkgs/by-name/sq/sqlline/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +
> +  mvnParameters = "-DskipTests";
> +
> +  # Patch the DOCTYPE declaration in manual.xml
> +  postPatch = ''
> +    sed -i 's|https://docbook.org/xml/4.2/docbookx.dtd|${docbook_xml_dtd_42}/xml/dtd/docbook/docbookx.dtd|' src/docbkx/manual.xml
> +    sed -i 's|PUBLIC "-//OASIS//DTD DocBook XML V4.1.2//EN"|PUBLIC "-//OASIS//DTD DocBook XML V4.2//EN"|' src/docbkx/manual.xml

Don't `sed` when you can `substituteInPlace` (mostly for better error reporting: `sed` silently fails when it couldn't find the pattern to replace while `--replace-fail` errors)
```suggestion
    substituteInPlace src/docbkx/manual.xml \
      --replace-fail "https://docbook.org/xml/4.2/docbookx.dtd" "${docbook_xml_dtd_42}/xml/dtd/docbook/docbookx.dtd" \
      --replace-fail 'PUBLIC "-//OASIS//DTD DocBook XML V4.1.2//EN"' 'PUBLIC "-//OASIS//DTD DocBook XML V4.2//EN"'
```
