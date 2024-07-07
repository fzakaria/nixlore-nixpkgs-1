From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name: document toplevel argument restrictions
Date: Sun, 07 Jul 2024 13:47:01 +0000
Message-ID: <325262.rc1667698348@nixpkgs.nixlore.dev>
In-Reply-To: <325262.patch.7d3eb1763319@nixpkgs.nixlore.dev>
References: <325262@nixpkgs.nixlore.dev> <325262.patch.7d3eb1763319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325262#discussion_r1667698348
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -76,6 +76,17 @@ and override its value in [`pkgs/top-level/all-packages.nix`](../top-level/all-p
> [...]
> +The list of toplevel arguments should be restricted to packages defined in the
> +common nixpkgs package set, and simple `enable*` boolean flags.
> +
> +As the expression is being `callPackage`'ed, both newly-defined packages, as
> +well as those added through the use of overlays will cause defaults to be
> +overwritten in a unexpected and hard-to-debug fashion.
> +
> +In case you're intending to write more flexible package expressions, consider

This is not `by-name`'s mistake. This is about `callPackage`. Whenever people use `callPackage` they are affected.
