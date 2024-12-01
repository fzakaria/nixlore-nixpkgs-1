From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.packagesFromDirectoryRecursive: Improved documentation
Date: Sun, 01 Dec 2024 11:14:19 +0000
Message-ID: <359898.rc1864855286@nixpkgs.nixlore.dev>
In-Reply-To: <359898.rc1862791811@nixpkgs.nixlore.dev>
References: <359898@nixpkgs.nixlore.dev> <359898.rc1862791811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359898#discussion_r1864855286
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -306,52 +306,65 @@ in
> [...]
> +    :::{.note}
> +    `awoo.nix` can get `owo` (as an attrset) in input, but not `uwu` directly.
> +    :::
> +    :::{.warning}
> +    As of now, `lib.packagesFromDirectoryRecursive` cannot create nested scopes for sub-directories.
> +
> +    In this example, a file `owo/bonk.nix` cannot expect `uwu` (from the same sub-directory) as a direct parameter.
> +    :::

It looks like there's a bug and it's possible to nest a single block, but its closing `:::` closes the parent block as well  :sweat: 

PS: Nevermind, it turns out `nixos-render-docs` expects `::::` for opening and closing the parent block.  I only found out by looking at its source code, where I ran into a test using nested blocks.

The behaviour which was previously exhibited is likely a misparse though, so I opened a bug for it: #360750
