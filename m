From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spatialite_tools: fix build
Date: Thu, 06 Feb 2025 15:58:45 +0000
Message-ID: <379785.rc1944985303@nixpkgs.nixlore.dev>
In-Reply-To: <379785.patch.dc9a868cc144@nixpkgs.nixlore.dev>
References: <379785@nixpkgs.nixlore.dev> <379785.patch.dc9a868cc144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379785#discussion_r1944985303
X-GitHub-Login: GaetanLepage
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

```suggestion
  ];
```
This is not needed. It is provided automatically on darwin now.
