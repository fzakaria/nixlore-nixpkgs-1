From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Document stability guarantee
Date: Thu, 11 Jul 2024 13:37:14 +0000
Message-ID: <322733.rc1674033569@nixpkgs.nixlore.dev>
In-Reply-To: <322733.rc1657970150@nixpkgs.nixlore.dev>
References: <322733@nixpkgs.nixlore.dev> <322733.rc1657970150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322733#discussion_r1674033569
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -57,6 +57,17 @@ Don't have multiple changes in one PR, instead split it up into multiple ones.
> [...]
> +
> +`lib` is the effective standard library for Nix, both for Nixpkgs and third-parties.
> +Because of that it's important to make sure that the interface isn't changed in a breaking way.
> +
> +The only exceptions are:
> +- Breaking changes to interfaces that aren't in a release yet
> +- Breaking changes that are unlikely to cause problems for users
> +- Removal of functions that have been deprecated for at least one release

I'd prefer for deprecations to start after old stable EOL, especially if it doesn't have the new alternative. That adds one month, but provides a guarantee that third party libraries work with all currently supported versions of lib, ensuring that maintainers don't get caught in this sequence of events:
- users report deprecation warning
- maintainer acts on it
- users report evaluation error on a supported Nixpkgs release
- frustrated maintainer has to revert or write a workaround

Alternatively, we could require a backporting of the new thing to stable / old stable to mitigate compatibility issues, but that's slightly more effort.
