From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name: document toplevel argument restrictions
Date: Mon, 08 Jul 2024 01:14:24 +0000
Message-ID: <325262.rc1667833033@nixpkgs.nixlore.dev>
In-Reply-To: <325262.rc1667698348@nixpkgs.nixlore.dev>
References: <325262@nixpkgs.nixlore.dev> <325262.rc1667698348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325262#discussion_r1667833033
X-GitHub-Login: eclairevoyant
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

The main restriction with by-name is that you can't use a custom callPackage, there's nothing else that I know of affecting the override interface. Besides, there is an upcoming check to enforce moving to by-name when touching packages at the top-level, so this suggestion doesn't make sense.

Let's just drop the sentence and make the guidelines more explicit if needed.
