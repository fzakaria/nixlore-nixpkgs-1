From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czkawka: fix darwin build
Date: Wed, 17 Apr 2024 18:04:53 +0000
Message-ID: <304667.rc1569259379@nixpkgs.nixlore.dev>
In-Reply-To: <304667.patch.fb74c8c37ed8@nixpkgs.nixlore.dev>
References: <304667@nixpkgs.nixlore.dev> <304667.patch.fb74c8c37ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304667#discussion_r1569259379
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cz/czkawka/package.nix b/pkgs/by-name/cz/czkawka/package.nix
> @@ -45,9 +45,10 @@ rustPlatform.buildRustPackage {
> [...]
>      gtk4
>      pango
> -  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    darwin.apple_sdk.frameworks.Foundation
> -  ];
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
> +    Foundation
> +    AppKit

```suggestion
    AppKit
    Foundation
```

ASCII be TOC al order
