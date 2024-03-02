From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak-builder: 1.2.3 -> 1.4.2
Date: Sat, 02 Mar 2024 20:23:50 +0000
Message-ID: <280152.rc1510032641@nixpkgs.nixlore.dev>
In-Reply-To: <280152.rc1506820167@nixpkgs.nixlore.dev>
References: <280152@nixpkgs.nixlore.dev> <280152.rc1506820167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280152#discussion_r1510032641
X-GitHub-Login: arthsmn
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

I tried to find a solution but upstream wasn't really welcoming so I don't think it'll be possible.
