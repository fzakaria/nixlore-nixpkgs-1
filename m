From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak-builder: 1.2.3 -> 1.4.2
Date: Thu, 29 Feb 2024 00:02:53 +0000
Message-ID: <280152.rc1506820167@nixpkgs.nixlore.dev>
In-Reply-To: <280152.patch.c0aefced56ec@nixpkgs.nixlore.dev>
References: <280152@nixpkgs.nixlore.dev> <280152.patch.c0aefced56ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280152#discussion_r1506820167
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/flatpak-builder/default.nix b/pkgs/development/tools/flatpak-builder/default.nix
> @@ -76,19 +76,17 @@ in stdenv.mkDerivation rec {
> [...]
> -    # this on our patch for Flatpak 0.99.
>      (substituteAll {
>        src = ./fix-test-paths.patch;
>        inherit glibcLocales;
> -      # FIXME use python3 for tests that rely on python2
> -      # inherit python2;
>      })
> +    ./fix-test-prefix.patch

This seems upstream-able. Would you be willing to submit a PR upstream and `fetchpatch` it?
