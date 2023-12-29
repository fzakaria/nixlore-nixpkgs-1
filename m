From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: improve documentation for writeText* functions
Date: Fri, 29 Dec 2023 15:06:00 +0000
Message-ID: <277171.rc1438294476@nixpkgs.nixlore.dev>
In-Reply-To: <277171.patch.1067c4fff12b@nixpkgs.nixlore.dev>
References: <277171@nixpkgs.nixlore.dev> <277171.patch.1067c4fff12b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277171#discussion_r1438294476
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -60,9 +60,57 @@ This sets [`allowSubstitutes` to `false`](https://nixos.org/nix/manual/#adv-attr
> [...]
> +  # (Optional) Whether to allow substituting from a binary cache.
> +  # Defaults to false, as the operation is assumed to be faster performed locally.
> +  # You may want to set this to true if the checking step is expensive.
> +  allowSubstitutes = true;
> +
> +  # (Optional) Whether to prefer building locally, even if faster remote builders are available.
> +  # Defaults to true for similar reasons.
> +  preferLocalBuild = false;

So does this take precedence on the above, so that if e.g. `allowSubstitutes = true && preferLocalBuild = true`, the build is kept local?
