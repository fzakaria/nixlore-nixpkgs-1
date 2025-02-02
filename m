From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Sun, 02 Feb 2025 10:53:35 +0000
Message-ID: <376988.rc1938461298@nixpkgs.nixlore.dev>
In-Reply-To: <376988.patch.0a1937114613@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev> <376988.patch.0a1937114613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#discussion_r1938461298
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -213,22 +213,13 @@ in
> [...]
> -        inputBuildPlatform:
> -        let
> -          elaborated = lib.systems.elaborate inputBuildPlatform;
> -        in
> -        if lib.systems.equals elaborated cfg.hostPlatform then
> -          cfg.hostPlatform # make identical, so that `==` equality works; see https://github.com/NixOS/nixpkgs/issues/278001
> -        else
> -          elaborated;

This one as well.
