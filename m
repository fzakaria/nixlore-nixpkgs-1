From: "luisnquin" <luisnquin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Wed, 24 Jul 2024 14:38:07 +0000
Message-ID: <328519.rc1689942106@nixpkgs.nixlore.dev>
In-Reply-To: <328519.rc1689279964@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.rc1689279964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1689942106
X-GitHub-Login: luisnquin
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

In the unstable channel we are at [1.78.0](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=rustc)

![image](https://github.com/user-attachments/assets/85e1fcf1-08a4-4651-9393-f6b6826c39df)

Can you test that version by switching it in your local toolchain?
