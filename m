From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: 16.4 -> 17.0
Date: Tue, 08 Oct 2024 16:17:03 +0000
Message-ID: <345260.rc1792167959@nixpkgs.nixlore.dev>
In-Reply-To: <345260@nixpkgs.nixlore.dev>
References: <345260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345260#discussion_r1792167959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -114,7 +115,8 @@ let
>        pkg-config
>        removeReferencesTo
>      ]
> -      ++ lib.optionals jitSupport [ llvmPackages.llvm.dev nukeReferences ];
> +      ++ lib.optionals jitSupport [ llvmPackages.llvm.dev nukeReferences ]
> +      ++ lib.optionals (atLeast "17") [ bison flex perl docbook_xml_dtd_45 docbook-xsl-nons libxslt ];

See https://peter.eisentraut.org/blog/2024/08/13/the-new-postgresql-17-make-dist for some more details
