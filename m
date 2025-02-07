From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spatialite_tools: fix build
Date: Fri, 07 Feb 2025 10:18:12 +0000
Message-ID: <379785.rc1946298584@nixpkgs.nixlore.dev>
In-Reply-To: <379785.rc1944985303@nixpkgs.nixlore.dev>
References: <379785@nixpkgs.nixlore.dev> <379785.rc1944985303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379785#discussion_r1946298584
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spatialite_tools/package.nix b/pkgs/by-name/sp/spatialite_tools/package.nix
> @@ -41,7 +42,14 @@ stdenv.mkDerivation rec {
>      proj
>      readosm
>      sqlite
> -  ];
> +  ] ++ lib.optional stdenv.hostPlatform.isDarwin libiconv;

TIL!
