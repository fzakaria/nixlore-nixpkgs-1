From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Sat, 08 Feb 2025 15:40:01 +0000
Message-ID: <380005.rc1947846999@nixpkgs.nixlore.dev>
In-Reply-To: <380005.patch.c0509c5baef0@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev> <380005.patch.c0509c5baef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#discussion_r1947846999
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -220,15 +220,7 @@ in
> [...]
> -        inputBuildPlatform:
> -        let
> -          elaborated = lib.systems.elaborate inputBuildPlatform;
> -        in
> -        if lib.systems.equals elaborated cfg.hostPlatform then
> -          cfg.hostPlatform # make identical, so that `==` equality works; see https://github.com/NixOS/nixpkgs/issues/278001
> -        else
> -          elaborated;

We might only want to do this part once the deprecation of `==` is over and it throws an error, right?
