From: "luisnquin" <luisnquin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Fri, 26 Jul 2024 18:12:30 +0000
Message-ID: <328519.rc1693438244@nixpkgs.nixlore.dev>
In-Reply-To: <328519.rc1689283778@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.rc1689283778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1693438244
X-GitHub-Login: luisnquin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/tsparser.nix b/pkgs/by-name/en/encore/tsparser.nix
> @@ -0,0 +1,72 @@
> [...]
> +      # the build complains about the diff between both cargo.lock files and
> +      # is necessary to have a cargo.lock since it contains git deps
> +      rm -rf tsparser/Cargo.lock
> +      cp ${cargoLockFile} Cargo.lock
> +
> +      # to avoid to compile "broken" members
> +      rm -rf runtimes
> +      substituteInPlace Cargo.toml \

It was trying to compile every workspace member... maybe I'm doing something wrong but that was a progress while trying to package this project.
