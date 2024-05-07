From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elogind: fix cross
Date: Tue, 07 May 2024 10:07:24 +0000
Message-ID: <309796.rc1592168759@nixpkgs.nixlore.dev>
In-Reply-To: <309796.patch.4cd0621ea05e@nixpkgs.nixlore.dev>
References: <309796@nixpkgs.nixlore.dev> <309796.patch.4cd0621ea05e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309796#discussion_r1592168759
X-GitHub-Login: AndersonTorres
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

Usually the formatter puts the ++ at next line. But I am not sure.
