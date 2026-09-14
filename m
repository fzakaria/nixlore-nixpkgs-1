From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: support bundler 2.6 checksums / make gemset.nix obsolete
Date: Mon, 14 Sep 2026 11:17:12 +0000
Message-ID: <372597.c5663095904@nixpkgs.nixlore.dev>
In-Reply-To: <372597@nixpkgs.nixlore.dev>
References: <372597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372597#issuecomment-5663095904
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I undrestand, nixpkgs itself will not benefit much from having checksums already in the `Gemfile.lock`, since the locking of dependencies is done by nixpkgs maintainers who wouldn’t mind (or already have tooling for) adding a `bundix` step to their workflow, which needs to happen out of band anyway. Those maintainers would _possibly_ save some time and resources with [nix-community/bundix#119](https://github.com/nix-community/bundix/pull/119), though, since it seems to skip fetching from Rubygems servers if the lockfile already provides checksums, so getting it merged and updating `maintainers/scripts/update-ruby-packages` to use it might be a viable thing to work on.
> 
> As for consumers of `bundlerEnv` etc in devshells where some IFD magic is tolerated, there is a can of worms to open, e.g. if we want to **support precompiled platform-specific gems**, which the community bundix currently does not support. I have a start in that direction [here](https://github.com/nix-community/bundix/commit/f3a100992aa62b5b4a29e32c770d80aaaa922efb). **CAVEAT:** As far as my research goes, I couldn’t think of a way to eliminate the need for developers to separately generate a `gemset.nix` and commit it to source control – even with IFD allowed – **if some gems are sourced from Git**, because they cannot be hashed without redundantly fetching them (anecdotally, a `Gemfile.lock` with checksums that I have seen did not include content hashes for `GIT` entries).
> 
> [@halfbyte-bevuta](https://github.com/halfbyte-bevuta) Good luck, and I hope you find my comment useful.

bundix does not try to connect once a local hash is present, making bundix an offline CLI - did you checked my comment? https://github.com/NixOS/nixpkgs/issues/372597#issuecomment-2656250943
