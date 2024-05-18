From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.6.0 -> 0.8.0; rocksdb_8_11: init at 8.11.4
Date: Sat, 18 May 2024 16:20:47 +0000
Message-ID: <304812.rc1605813416@nixpkgs.nixlore.dev>
In-Reply-To: <304812.patch.def1398f8698@nixpkgs.nixlore.dev>
References: <304812@nixpkgs.nixlore.dev> <304812.patch.def1398f8698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304812#discussion_r1605813416
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26597,6 +26606,26 @@ with pkgs;
> [...]
> +      hash = "sha256-OHwUWSUW6ovLQTxnuUrolQGhxbhp4YqKSH+ZTpe2WXc=";
> +      fetchSubmodules = true;
> +    };
> +    cargoDeps = old.cargoDeps.overrideAttrs (_: {
> +      inherit src;
> +      outputHash = "sha256-M4mAUI4hBso9rlSrRxpjO/DoWqKwg38kMAhb0E33onE=";
> +    });
> +    env = old.env // {

Instead of tinkering with the `env` here, we could also just use `override` to use the desired rocksdb.
Due to the planned migration to by-name here we sadly have to do `(stalwart-mail.override { rocksdb_8_11 = rocksdb_8_3; })`
which might be a bit counter intuitive. 
If we would not migrate to by-name, we could use `(stalwart-mail.override { rocksdb = rocksdb_8_3; })` and use ` stalwart_mail = (callPackage ../servers/mail/stalwart { }).override { rocksdb = rocksdb_8_11; }`  for the "new" version until the rust crate catches up with the rocksdb version. Ofc we would then need to use just `rocksdb` in the package definition, if it would be changed.

Not  saying that its optimal, i am also totally fine keeping the code like it is.
