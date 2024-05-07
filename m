From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elogind: fix cross
Date: Tue, 07 May 2024 10:11:19 +0000
Message-ID: <309796.rc1592173444@nixpkgs.nixlore.dev>
In-Reply-To: <309796.rc1592168759@nixpkgs.nixlore.dev>
References: <309796@nixpkgs.nixlore.dev> <309796.rc1592168759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309796#discussion_r1592173444
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/elogind/default.nix b/pkgs/applications/misc/elogind/default.nix
> @@ -47,11 +48,14 @@ stdenv.mkDerivation rec {
> [...]
> +    python3
> +    python3Packages.lxml
>    ];
>  
> -  buildInputs =
> -    if enableSystemd then [ udev ] else [ eudev ];
> +  buildInputs = [ libcap ] ++
> +    (if enableSystemd then [ udev ] else [ eudev ]);

In this case it puts it all on a single line, so I've gone with that.
