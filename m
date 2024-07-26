From: "luisnquin" <luisnquin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Fri, 26 Jul 2024 18:11:11 +0000
Message-ID: <328519.rc1693437124@nixpkgs.nixlore.dev>
In-Reply-To: <328519.rc1689279964@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.rc1689279964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1693437124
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

Is it possible to use a flake in **nixpkgs**? I will research more about it.

Another option I was thinking about was to use the binaries provided by the releases that https://encore.dev/install.sh uses, at least until we can properly package with the source code.

In the current state of the package, we are not even setting the version in the binary and I'm having some problems when trying to compile a project (tsparser doesn't have a **dist** directory in **node_modules**), but if I use the binaries from the release URL I don't have a problem trying to compile a TypeScript project.
