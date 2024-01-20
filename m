From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Sat, 20 Jan 2024 09:24:52 +0000
Message-ID: <278522.rc1460321793@nixpkgs.nixlore.dev>
In-Reply-To: <278522.rc1460309540@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.rc1460309540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1460321793
X-GitHub-Login: lf-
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

Hmmm. I can see why this would be faulty. Putting it in pkgs is ugly for different reasons of (very) poor discoverability, since it's mixed into a delicious soup of packages in all-packages, which is annoying.
