From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: fix compiling with clang
Date: Thu, 07 Nov 2024 03:39:29 +0000
Message-ID: <348676.rc1832007581@nixpkgs.nixlore.dev>
In-Reply-To: <348676.patch.8477b05aac86@nixpkgs.nixlore.dev>
References: <348676@nixpkgs.nixlore.dev> <348676.patch.8477b05aac86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348676#discussion_r1832007581
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
> @@ -19,7 +19,16 @@ stdenv.mkDerivation rec {
>      # fix reproducibile output, in particular in the grub2 build
>      # https://savannah.gnu.org/bugs/index.php?59658
>      ./0001-msginit-Do-not-use-POT-Creation-Date.patch
> -  ];
> +  ]
> +    # An accidental inclusion in https://marc.info/?l=glibc-alpha&m=150511271003225&w=2

Searching the glibc commits I can't find that this set was ever included and was just something that other distros maintainer accidentally included in their build
