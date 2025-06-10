From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl-2511: announce projected `x86_64-darwin` deprecation
Date: Tue, 10 Jun 2025 14:05:22 +0000
Message-ID: <415566.rc2138006219@nixpkgs.nixlore.dev>
In-Reply-To: <415566.patch.a0e48fec74df@nixpkgs.nixlore.dev>
References: <415566@nixpkgs.nixlore.dev> <415566.patch.a0e48fec74df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415566#discussion_r2138006219
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -3,6 +3,9 @@
>  ## Highlights {#sec-nixpkgs-release-25.11-highlights}
> 
> +- The `x86_64-darwin` platform will be deprecated within the next few years, in light of Apple’s announcement that macOS 26 will be the final version to support Intel Macs.
> +  Based on Apple’s security support policy and our available build and maintenance resources, we expect the first Nixpkgs release without `x86_64-darwin` support to be between 26.11 and 28.11.

Realistically, I don’t think we’ll be able to maintain support past 27.05. 27.11 will release after macOS 28, which will have diminished Rosetta 2 support. Depending on what that looks like, it may not be feasible for contributors to build and test on x86_64-darwin. We could maintain x86_64-darwin as a cross target, but that comes with some pretty big caveats (like no Python support).
