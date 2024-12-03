From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-spellcheck: move to pkgs/by-name
Date: Tue, 03 Dec 2024 04:56:16 +0000
Message-ID: <356513.rc1867052466@nixpkgs.nixlore.dev>
In-Reply-To: <356513.rc1845315118@nixpkgs.nixlore.dev>
References: <356513@nixpkgs.nixlore.dev> <356513.rc1845315118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356513#discussion_r1867052466
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-spellcheck/package.nix b/pkgs/by-name/ca/cargo-spellcheck/package.nix
> @@ -21,7 +20,10 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ rustPlatform.bindgenHook ];
>  
> -  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ Security SystemConfiguration ];
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +    darwin.apple_sdk.frameworks.SystemConfiguration
> +  ];

Ah, gotcha, sorry, reading the original post it's clear now, my apologies :facepalm: 

Should be good to go now!
