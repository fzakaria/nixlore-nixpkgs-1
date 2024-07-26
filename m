From: "fredr" <fredr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Fri, 26 Jul 2024 07:54:49 +0000
Message-ID: <328519.rc1692659887@nixpkgs.nixlore.dev>
In-Reply-To: <328519.rc1689279964@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.rc1689279964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1692659887
X-GitHub-Login: fredr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/tsparser.nix b/pkgs/by-name/en/encore/tsparser.nix
> @@ -0,0 +1,72 @@
> [...]
> +      cp ${cargoLockFile} Cargo.lock
> +
> +      # to avoid to compile "broken" members
> +      rm -rf runtimes
> +      substituteInPlace Cargo.toml \
> +        --replace 'members = ["runtimes/core", "runtimes/js", "tsparser"]' 'members = ["tsparser"]' \
> +
> +      substituteInPlace tsparser/src/bin/tsparser-encore.rs \

I tried downgrading, and I got the same issue on 1.78.0. Would it be an option to use something like fenix? they have a more up to date rust version.
