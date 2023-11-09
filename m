From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.servant-JuicyPixels: unbreak
Date: Thu, 09 Nov 2023 13:21:05 +0000
Message-ID: <266449.rc1387992597@nixpkgs.nixlore.dev>
In-Reply-To: <266449.patch.704a2b7c9d16@nixpkgs.nixlore.dev>
References: <266449@nixpkgs.nixlore.dev> <266449.patch.704a2b7c9d16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266449#discussion_r1387992597
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -265763,7 +265763,6 @@ self: {
>         license = lib.licenses.bsd3;
>         hydraPlatforms = lib.platforms.none;

```suggestion
```

You also need to remove `hydraPlatforms = none`, otherwise Hydra won't build it and it won't end up in the cache!
