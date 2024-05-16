From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.6.0 -> 0.8.0; rocksdb_8_11: init at 8.11.4
Date: Thu, 16 May 2024 13:56:01 +0000
Message-ID: <304812.rc1603403554@nixpkgs.nixlore.dev>
In-Reply-To: <304812.patch.def1398f8698@nixpkgs.nixlore.dev>
References: <304812@nixpkgs.nixlore.dev> <304812.patch.def1398f8698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304812#discussion_r1603403554
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26597,6 +26606,28 @@ with pkgs;
> [...]
> +    };
> +    cargoDeps = old.cargoDeps.overrideAttrs (_: {
> +      inherit src;
> +      outputHash = "sha256-M4mAUI4hBso9rlSrRxpjO/DoWqKwg38kMAhb0E33onE=";
> +    });
> +    env = {
> +      OPENSSL_NO_VENDOR = true;
> +      ZSTD_SYS_USE_PKG_CONFIG = true;

I think you can inherit those two lines by just overriding the two rocksdb settings:

```nix
env = old.env // {
  ROCKSDB_INCLUDE_DIR = /*...*/;
  ROCKSDB_LIB_DIR = /*...*/;
};
```
