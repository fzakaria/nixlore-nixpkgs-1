From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixpkgs-manual: Document `runCommandWith`, refactor `runCommand{,CC,Local}`
Date: Fri, 09 Aug 2024 09:11:27 +0000
Message-ID: <333262.rc1711108404@nixpkgs.nixlore.dev>
In-Reply-To: <333262.rc1710318493@nixpkgs.nixlore.dev>
References: <333262@nixpkgs.nixlore.dev> <333262.rc1710318493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333262#discussion_r1711108404
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -3,19 +3,36 @@
> [...]
> +
> +`runLocal :: Bool`
> +:   Whether to forces the derivation to be built locally, forgoing the use of substitutors and distributed builds.
> +    This is intended for very cheap commands (<1s execution time) which can be sped up by avoiding the network round-trip(s).
> +    Its effect is to set [`preferLocalBuild = true`][preferLocalBuild] and [`allowSubstitutes = false`][allowSubstitutes].
> +
> +   ::: {.note}
> +   This prevents the use of substitutors, so only set `runLocal` (or use `runCommandLocal`) when certain the user will

Done: fixed the typos, and added links to the nix manual's glossary on nix.dev
