From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: improve documentation for writeText* functions
Date: Fri, 29 Dec 2023 16:09:05 +0000
Message-ID: <277171.rc1438319714@nixpkgs.nixlore.dev>
In-Reply-To: <277171.rc1438294676@nixpkgs.nixlore.dev>
References: <277171@nixpkgs.nixlore.dev> <277171.rc1438294676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277171#discussion_r1438319714
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -60,9 +60,57 @@ This sets [`allowSubstitutes` to `false`](https://nixos.org/nix/manual/#adv-attr
> [...]
> +  # (Optional) Whether to prefer building locally, even if faster remote builders are available.
> +  # Defaults to true for similar reasons.
> +  preferLocalBuild = false;
> +}
> +```
> +
> +Note that the output of `writeText` is a derivation, which will coerce to the store path of its output,
> +which will not match the path of the actual file if `destination` is set.

See this for inspo: https://github.com/NixOS/nixpkgs/pull/277534/files#diff-8a106493610a86c515f3db384752ad3ae3ccfe7ec7eaa2b1bb50674e23c961e8R80-R88
