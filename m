From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asm-lsp: 0.4.2 -> 0.6.0
Date: Thu, 02 May 2024 12:28:27 +0000
Message-ID: <308506.rc1587551788@nixpkgs.nixlore.dev>
In-Reply-To: <308506.patch.bf056df8071e@nixpkgs.nixlore.dev>
References: <308506@nixpkgs.nixlore.dev> <308506.patch.bf056df8071e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308506#discussion_r1587551788
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asm-lsp/package.nix b/pkgs/by-name/as/asm-lsp/package.nix
> @@ -26,7 +26,15 @@ rustPlatform.buildRustPackage {
>      openssl
>    ];
>  
> -  cargoHash = "sha256-x8Cj39Wki+pdoNIO8QPGK29KFJrHtDMoZJIXFEldno0=";
> +  cargoLock = {
> +    lockFile = "${src}/Cargo.lock";
> +  };

Inline this:

```nix
cargoLock.lockFile = ...
```
