From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] avrdude: updates and enablement of compile-time features
Date: Thu, 11 Apr 2024 13:58:03 +0000
Message-ID: <303276.rc1561069433@nixpkgs.nixlore.dev>
In-Reply-To: <303276.patch.07b7ca834561@nixpkgs.nixlore.dev>
References: <303276@nixpkgs.nixlore.dev> <303276.patch.07b7ca834561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303276#discussion_r1561069433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/avrdude/default.nix b/pkgs/development/embedded/avrdude/default.nix
> @@ -19,9 +23,10 @@ stdenv.mkDerivation rec {
>      texliveMedium
>      texinfo
>      texi2html
> -  ];
> +  ] ++ lib.optionals (!lib.meta.availableOn stdenv.hostPlatform elfutils) [ libelf ];

Not sure why we need it in nativeBuildInputs here.
