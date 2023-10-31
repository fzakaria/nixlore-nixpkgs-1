From: "qkaiser" <qkaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lief: fix darwin support
Date: Tue, 31 Oct 2023 15:54:23 +0000
Message-ID: <264586.rc1377819399@nixpkgs.nixlore.dev>
In-Reply-To: <264586.rc1377604045@nixpkgs.nixlore.dev>
References: <264586@nixpkgs.nixlore.dev> <264586.rc1377604045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264586#discussion_r1377819399
X-GitHub-Login: qkaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lief/default.nix b/pkgs/development/libraries/lief/default.nix
> @@ -33,14 +33,16 @@ stdenv.mkDerivation rec {
>      python
>    ];
>  
> +  CXXFLAGS = lib.optional stdenv.isDarwin [ "-faligned-allocation" "-fno-aligned-new" "-fvisibility=hidden" ];

Thanks for the suggestion ! Applied.
