From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Sun, 03 Aug 2025 23:40:22 +0000
Message-ID: <412768.c3148779355@nixpkgs.nixlore.dev>
In-Reply-To: <412768@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#issuecomment-3148779355
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just spotted this for the first time in a build and find the behaviour of this _really_ confusing.
When I saw `NIX_MAIN_PROGRAM` in my build environment I immediately thought it must be a bug.

I'm not a fan of introducing a new environment variable with questionable semantics: overriding a `meta` variable can have the unintended consequence of a rebuild.
Afaik this is not the case for anything else in nixpkgs, and is _really_ not obvious or intuitive.
Nixpkgs is still missing a lot of `meta.mainProgram` entries and adding them via overrides should _not_ mean that you're not getting binary cache hits.

I'm tempted to revert before this can make it out into a release.
At the very least I think we should revert until we can have a proper discussion around the expected semantics of meta and overrides.
