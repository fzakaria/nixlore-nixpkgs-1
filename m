From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] milu: unbreak on GCC 14, modernize
Date: Mon, 17 Mar 2025 06:04:58 +0000
Message-ID: <388845.rc1997985877@nixpkgs.nixlore.dev>
In-Reply-To: <388845.patch.7e41da72a0aa@nixpkgs.nixlore.dev>
References: <388845@nixpkgs.nixlore.dev> <388845.patch.7e41da72a0aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388845#discussion_r1997985877
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/milu/package.nix b/pkgs/by-name/mi/milu/package.nix
> @@ -25,20 +26,28 @@ stdenv.mkDerivation {
> [...]
> +    "-Wno-implicit-function-declaration"
> +    "-Wno-error=int-conversion"
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp bin/milu $out/bin
> +  '';

Is this absolutely needed?

If yes then add `runHook preInstall` and `runHook postInstall` at the start and end respectively.
