From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] macOS support for NixOS tests
Date: Sun, 21 Jan 2024 19:07:56 +0000
Message-ID: <282401.rc1461062860@nixpkgs.nixlore.dev>
In-Reply-To: <282401.patch.724e0212b560@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev> <282401.patch.724e0212b560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401#discussion_r1461062860
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -185,10 +185,25 @@ let
> [...]
> +    # This maps each entry in lib.systems.examples to its own package set where
> +    # packages are built and run on that system.  For example,
> +    # pkgsLocal.x86_64-linux.hello will refer to the "hello" package bult for
> +    # x86_64-linux.
> +    #
> +    # This is essentially the same thing as pkgsCross except for localSystem
> +    # instead of crossSystem.
> +    pkgsLocal =

You'll need to add this new package set to this exclusion list, or ofborg will infinitely recurse: https://github.com/NixOS/nixpkgs/blob/1b439a273dadd4c675e81a0e05abbc9258889c02/pkgs/top-level/release-attrpaths-superset.nix#L50

(We just ran into this issue with https://github.com/NixOS/nixpkgs/pull/274089 :laughing: )
