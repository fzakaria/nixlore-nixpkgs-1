From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edk2: fix hash
Date: Sun, 07 Jul 2024 15:42:51 +0000
Message-ID: <325267.rc1667718495@nixpkgs.nixlore.dev>
In-Reply-To: <325267.patch.9bdaa80e1b9c@nixpkgs.nixlore.dev>
References: <325267@nixpkgs.nixlore.dev> <325267.patch.9bdaa80e1b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325267#discussion_r1667718495
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
> @@ -51,7 +51,9 @@ edk2 = stdenv.mkDerivation {
>      repo = "edk2";
>      rev = "edk2-stable${edk2.version}";
>      fetchSubmodules = true;
> -    hash = "sha256-7vNodHocwqQiO0ZXtqo8lEOFyt8JkFHcAathEhrKWE0=";
> +    # Note: Hash changes whenever OpenSSL package is upgraded,
> +    #       whenever upgrading edk2 check for concurrent OpenSSL upgrades
> +    hash = "sha256-4JDeA4QBa/FYqgHi5l6FT9EdcTtFvIbKzO+ywT1BsC8=";

uff. That's bad. We should create a second derivation that takes this fixed-input derivation as an input and puts a new patched source tree.
