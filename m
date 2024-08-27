From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc910.haskell-language-server: fix package
Date: Tue, 27 Aug 2024 22:36:45 +0000
Message-ID: <337720.rc1733598087@nixpkgs.nixlore.dev>
In-Reply-To: <337720.rc1733584414@nixpkgs.nixlore.dev>
References: <337720@nixpkgs.nixlore.dev> <337720.rc1733584414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337720#discussion_r1733598087
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -226391,7 +226411,6 @@ self: {
>         ];
>         description = "Haskell binding to OpenCV-3.x extra modules";
>         license = lib.licenses.bsd3;
> -       hydraPlatforms = lib.platforms.none;

Okay so I guess the problem is that `opencv-extra` got removed from the `transitive-broken` list in this PR, presumably because of an automatic `cabal2nix` thing, presumably because of something to do with me removing the overrides in https://github.com/NixOS/nixpkgs/pull/336110 or `opencv3` getting removed. Beyond that I don’t know why it would happen.
