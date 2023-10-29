From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Sun, 29 Oct 2023 09:13:15 +0000
Message-ID: <264126.rc1375398399@nixpkgs.nixlore.dev>
In-Reply-To: <264126.r1702922379@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev> <264126.r1702922379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#discussion_r1375398399
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/m4rie/default.nix b/pkgs/development/libraries/science/math/m4rie/default.nix
> @@ -21,6 +21,7 @@ stdenv.mkDerivation rec {
>      m4ri
>    ];
>  
> +  makeFlags = [] ++ lib.optionals stdenv.isDarwin [ "CFLAGS=-O0" ];

consider leaving a comment, otherwise people on linux could be tempted to remove it as unnecessary.
