From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigi: 3.6.1 -> 3.6.3
Date: Thu, 08 Feb 2024 09:56:02 +0000
Message-ID: <287165.rc1482702269@nixpkgs.nixlore.dev>
In-Reply-To: <287165.patch.e9e6134be565@nixpkgs.nixlore.dev>
References: <287165@nixpkgs.nixlore.dev> <287165.patch.e9e6134be565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287165#discussion_r1482702269
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sigi/default.nix b/pkgs/applications/misc/sigi/default.nix
> @@ -2,14 +2,14 @@
> [...]
>    src = fetchCrate {
>      inherit pname version;
> -    sha256 = "sha256-UL4V/5XvqaqO4R2ievw379D/rzHf/ITgvG3BcSbMeTQ=";
> +    sha256 = "sha256-JGQ9UbkS3Q1ohy6vtiUlPijuffH4Gb99cZCKreGqE/U=";
>    };
>  
> -  cargoSha256 = "sha256-wzTUK4AvJmBK7LX7CLCAeAXLDxMJA/3qs/KT1+pMaoI=";
> +  cargoSha256 = "sha256-W/ekk4tsYxG7FXzJW5i0Ii7nLgDHCSCjO3couN+/sMk=";

 https://nixos.org/manual/nixpkgs/stable/#rust

consider changing to `cargoHash` and `hash`

`buildRustPackage requires either the cargoSha256 or the cargoHash attribute which is computed over all crate sources of this package. cargoHash256 is used for traditional Nix SHA-256 hashes, such as the one in the example above. cargoHash should instead be used for [SRI](https://www.w3.org/TR/SRI/) hashes`
