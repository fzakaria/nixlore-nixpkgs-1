From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add stdenv passthru chapter
Date: Fri, 07 Jun 2024 20:05:30 +0000
Message-ID: <315909.rc1631640316@nixpkgs.nixlore.dev>
In-Reply-To: <315909.rc1621963550@nixpkgs.nixlore.dev>
References: <315909@nixpkgs.nixlore.dev> <315909.rc1621963550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315909#discussion_r1631640316
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/README.md b/pkgs/development/mobile/androidenv/README.md
> @@ -6,7 +6,7 @@
>  4. Update the relevant argument defaults in `compose-android-packages.nix`
>  
>  # How to run tests
> -You may need to make yourself familiar with [tests](https://nixos.org/manual/nixpkgs/stable/#var-meta-tests), and [Writing larger package tests](https://nixos.org/manual/nixpkgs/stable/#ssec-package-tests-writing) in the Manual, then run tests locally with:
> +You may need to make yourself familiar with [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests), and [Writing larger package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#writing-larger-package-tests), then run tests locally with:

Some notes:
- Fully agree that it's a problem that markdown links could become invalid. We should use https://github.com/serokell/xrefcheck to fix this, would be super easy to run in CI actually
- Fully agree that it's a problem that anchors could become invalid when the sections are renamed. There's no good fix here, other than trying not to or to manually insert backwards compatible aliases.
- The proper fix really is to create some infrastructure for building all Markdown files throughout Nixpkgs into a separate contributors manual, with links between them, some custom syntax for stable anchors, etc.
- Yes at that point it's almost like the user reference manual, but with notably differences (see also https://github.com/NixOS/nixpkgs/issues/244056):
  - There should only be one rendered version of the contributors manual, there's no "stable" contributor docs, because you can't contribute to a past version
  - We can make "breaking" changes to the contributor docs at any time
  - The contributor docs aren't useful to a non-contributor
  - The contributor docs should mirror the repo structure (which itself also isn't stable) and be easily discoverable from that.

And the relative links are definitely the way to go imo, because they also work on different branches :)
