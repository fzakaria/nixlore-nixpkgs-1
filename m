From: "eldritch-cookie" <eldritch-cookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc910.haskell-language-server: fix package
Date: Tue, 27 Aug 2024 22:46:54 +0000
Message-ID: <337720.rc1733604274@nixpkgs.nixlore.dev>
In-Reply-To: <337720.rc1733584414@nixpkgs.nixlore.dev>
References: <337720@nixpkgs.nixlore.dev> <337720.rc1733584414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337720#discussion_r1733604274
X-GitHub-Login: eldritch-cookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -226391,7 +226411,6 @@ self: {
>         ];
>         description = "Haskell binding to OpenCV-3.x extra modules";
>         license = lib.licenses.bsd3;
> -       hydraPlatforms = lib.platforms.none;

i didn't manually touch hackage-packages.nix i just modified the configuration file of the generator and regenerated, crucially i didn't touch broken.yaml. the problem is that opencv-extra wasn't there but only on the transitive broken file which is regenerated when you run the script.
