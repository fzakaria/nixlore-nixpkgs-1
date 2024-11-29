From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Fri, 29 Nov 2024 22:29:08 +0000
Message-ID: <282798.rc1863967728@nixpkgs.nixlore.dev>
In-Reply-To: <282798.rc1863966819@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev> <282798.rc1863966819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#discussion_r1863967728
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -133,13 +150,19 @@ let
> [...]
> +          or
> +
> +          outputHashes = {
> +            "${pkg.name}-${pkg.version}${suffix}" = "<hash>";
> +          };
> +
>            If you use `buildRustPackage`, you can add this attribute to the `cargoLock`
>            attribute set.

The format works with https://github.com/junjihashimoto/qdrant/blob/nix/v1.8.4/flake.nix .
For example, the outputHashes is:
```
          cargoLock = {
            lockFile = ./Cargo.lock;
            outputHashes = {
              "quantization-0.1.0" = "sha256-ggVqJiftu0nvyEM0dzsH0JqIc/Z1XILyUSKiJHeuuZs=";
              "tonic-0.9.2" = "sha256-ZlcDUZy/FhxcgZE7DtYhAubOq8DMSO17T+TCmXar1jE=";
              "wal-0.1.2-acaf1b2ebd5de3a871f4d2c48e13fc8788ffa43b" = "sha256-CeHQWHUVsHZvIy/7ftDWzbJ7BTARjsKvWHinEjhgL10=";
              "wal-0.1.2-fad0e7c48be58d8e7db4cc739acd9b1cf6735de0" = "sha256-nBGwpphtj+WBwL9TmWk7qXiEqlIWkgh/2V9uProqhMk=";
            };
          };
```
