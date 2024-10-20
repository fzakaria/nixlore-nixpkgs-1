From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monolith: 2.8.1 -> 2.8.3
Date: Sun, 20 Oct 2024 15:56:18 +0000
Message-ID: <340178.rc1807877776@nixpkgs.nixlore.dev>
In-Reply-To: <340178.patch.1fe651e76ca9@nixpkgs.nixlore.dev>
References: <340178@nixpkgs.nixlore.dev> <340178.patch.1fe651e76ca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340178#discussion_r1807877776
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/monolith/default.nix b/pkgs/tools/backup/monolith/default.nix
> @@ -23,17 +20,18 @@ rustPlatform.buildRustPackage rec {
>  
>    OPENSSL_NO_VENDOR = true;
>  
> -  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
> -  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ openssl ]
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv Security SystemConfiguration ];

The conditionals shouldn't be removed when marking a package broken.
