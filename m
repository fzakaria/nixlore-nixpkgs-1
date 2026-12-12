From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnu-cim, pokemonsay, pulsar, rmate-sh, silice: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 15:06:08 +0000
Message-ID: <601267.rc4899048462@nixpkgs.nixlore.dev>
In-Reply-To: <601267.patch.2a094bfe6198@nixpkgs.nixlore.dev>
References: <601267@nixpkgs.nixlore.dev> <601267.patch.2a094bfe6198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601267#discussion_r4899048462
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/silice/package.nix b/pkgs/by-name/si/silice/package.nix
> @@ -37,7 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>    buildInputs = [
>      libuuid
> -  ];
> +  ]
> +  # Shebangs of the board scripts under frameworks
> +  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;

why the availableOn logic here?
