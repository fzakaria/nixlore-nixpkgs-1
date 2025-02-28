From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veridian: init at 0-unstable-2024-12-25
Date: Fri, 28 Feb 2025 18:38:16 +0000
Message-ID: <382957.c2691311768@nixpkgs.nixlore.dev>
In-Reply-To: <382957@nixpkgs.nixlore.dev>
References: <382957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382957#issuecomment-2691311768
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might know that running `nix-build -A mimalloc` will build the first output of the package, which is called `out` by default.

You can explicitly tell it to build get the `out` output by running `nix-build -A mimalloc.out` and you will see the same `result` directory.

However, (this is not obvious at all), the `mkDerivation` builder and everything based on it will try to get the `dev` output of the packages that are put into `buildInputs`.

You didn't see the `mimalloc-config.cmake` file because it's in the `dev` output.
You can build get `dev` output by running `nix-build -A mimalloc.dev`.
If you look into the generated `result-dev/lib/cmake` directory, you can find the `mimalloc-config.cmake` file.
