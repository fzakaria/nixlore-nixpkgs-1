From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] oxipng: fix build on aarch64-linux
Date: Sun, 16 Feb 2025 19:01:30 +0000
Message-ID: <382544.rc1957391616@nixpkgs.nixlore.dev>
In-Reply-To: <382544.rc1957350905@nixpkgs.nixlore.dev>
References: <382544@nixpkgs.nixlore.dev> <382544.rc1957350905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382544#discussion_r1957391616
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxipng/package.nix b/pkgs/by-name/ox/oxipng/package.nix
> @@ -21,8 +19,11 @@ rustPlatform.buildRustPackage rec {
>    useFetchCargoVendor = true;
>    cargoHash = "sha256-Z0otTCFwtGuSC1XBM3jcgGDFPZuMzQikZaYCnR+S6Us=";
>  
> -  # See https://github.com/shssoichiro/oxipng/blob/14b8b0e93a/.cargo/config.toml#L5
> -  nativeCheckInputs = [ qemu ];
> +  # don't require qemu for aarch64-linux tests

Not sure about this. This is intended to show that there are two reasons this file needs to be changed/removed

* qemu for aarch64-linux tests
* linker for aarch64-linux
