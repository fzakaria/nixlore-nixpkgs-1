From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Sat, 20 Jan 2024 09:10:22 +0000
Message-ID: <278522.rc1460315235@nixpkgs.nixlore.dev>
In-Reply-To: <278522.rc1460309540@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.rc1460309540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1460315235
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -232,6 +232,60 @@ in {
> [...]
> +  /* Whether this nixpkgs is being used directly as a flake.
> +
> +     Note that this is not set for `import nixpkgs` from another flake; it is
> +     only set if using `nixpkgs.lib` or the `lib` flake.
> +
> +     Type: Bool
> +   */
> +  isFlake =

Ohh
I glossed over the Nixpkgs library flake. Should that even have `isFlakeLib`? I think not; that `lib` is / should be very very close to the traditional library.

The library flake should definitely not expose its parent directory. That was never the intended architecture before flakes, and it would perpetuate (well, relatively) the current inefficiency of subdirectory flakes.
