From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix build of gargoyle libs
Date: Sun, 05 May 2024 01:23:21 +0000
Message-ID: <308934.rc1590189490@nixpkgs.nixlore.dev>
In-Reply-To: <308934.rc1589845790@nixpkgs.nixlore.dev>
References: <308934@nixpkgs.nixlore.dev> <308934.rc1589845790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308934#discussion_r1590189490
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1366,6 +1366,12 @@ self: super: {
>      pkgs.postgresqlTestHook
>    ] super.users-postgresql-simple;
>  
> +  # Need https://github.com/obsidiansystems/gargoyle/pull/45

Hmm that seems to require manually specifying a hash for each subpatch, so when there's N patches and M libs that's N*M hashes.
I don't see that being used often or even feasible for something like the libs from the servant repo, let alone amazonka/gogol.

What I had in mind would be something more like a "relative" parameter but for `applyPatch`/`appendPatch`, e.g.

```nix
let 
  applyPatchRelative = ???;
  mainpatch = fetchPatch { ... };
  subpatch = applyPatchRelative mainpatch;
in {
  gargoyle = subpatch "gargoyle" super.gargoyle;
  gargoyle-postgresql = subpatch "gargoyle-postgresql" super.gargoyle-postgresql;
  gargoyle-postgresql-nix = subpatch "gargoyle-postgresql-nix" super.gargoyle-postgresql-nix;
  gargoyle-postgresql-connect = subpatch "gargoyle-postgresql-connect" super.gargoyle-postgresql-connect;
}
```
