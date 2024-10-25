From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: 16.4 -> 17.0
Date: Fri, 25 Oct 2024 19:15:30 +0000
Message-ID: <345260.rc1817227646@nixpkgs.nixlore.dev>
In-Reply-To: <345260.rc1792167959@nixpkgs.nixlore.dev>
References: <345260@nixpkgs.nixlore.dev> <345260.rc1792167959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345260#discussion_r1817227646
X-GitHub-Login: wolfgangwalther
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

Thanks for digging that out. So we can either build the docs ourselves or fetch the additional tarball for the docs. It seems to me that "building ourselves" is more in the spirit of nixpkgs, so went with that and added all the nativeBuildInputs here.
