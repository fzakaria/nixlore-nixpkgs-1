From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdrkit: darwin link with CF
Date: Mon, 28 Oct 2024 16:27:57 +0000
Message-ID: <351761.rc1819376773@nixpkgs.nixlore.dev>
In-Reply-To: <351761.patch.0046e1398949@nixpkgs.nixlore.dev>
References: <351761@nixpkgs.nixlore.dev> <351761.patch.0046e1398949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351761#discussion_r1819376773
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/cdrkit/default.nix b/pkgs/tools/cd-dvd/cdrkit/default.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ zlib bzip2 perl ] ++
>      lib.optionals stdenv.hostPlatform.isLinux [ libcap ] ++
> -    lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [ Carbon IOKit iconv ]);
> +    lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];

This is a NOP.
