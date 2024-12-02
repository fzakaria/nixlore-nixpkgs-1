From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-spellcheck: move to pkgs/by-name
Date: Mon, 02 Dec 2024 20:12:00 +0000
Message-ID: <356513.rc1866548369@nixpkgs.nixlore.dev>
In-Reply-To: <356513.rc1845315118@nixpkgs.nixlore.dev>
References: <356513@nixpkgs.nixlore.dev> <356513.rc1845315118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356513#discussion_r1866548369
X-GitHub-Login: getchoo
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

It seems the recent force push was only a rebase. Let me know if you're still interested in making this change, otherwise ping me in a couple days for a merge if there are no other reviews :)
