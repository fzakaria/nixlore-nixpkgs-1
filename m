From: "tmillr" <tmillr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim treesitter plugin conflicts with bundled treesitter grammer
Date: Wed, 04 Sep 2024 16:54:36 +0000
Message-ID: <282927.c2329559505@nixpkgs.nixlore.dev>
In-Reply-To: <282927@nixpkgs.nixlore.dev>
References: <282927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282927#issuecomment-2329559505
X-GitHub-Login: tmillr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

idk if it's the same issue, but I recently updated my nixpkgs and just noticed today that several parsers were missing, which is strange to me because I'm simply using `nvim-treesitter.withAllGrammars` as one of my plugins and it was working fine for me before (i.e. I'd get all the parsers and they'd be reachable within nvim at runtime). I think that some of the recent changes in nixpkgs may have caused it?

I've now spent 6+ hours trying to get to the root of it and it's driving me absolutely nuts lol. I wasn't able to figure out or fix the root cause, but I did learn a couple things. There seems to be some strange things going on and it's hard to debug. The bug seems to be occurring inside `makeNeovimConfig` and appears to be due to "conflicting" dependencies. When I remove all of my plugins except `nvim-treesitter.withAllGrammars`, it seems to work correctly, but with all of my plugins I end up with just the `query.so` parser instead? So, finally, I stumbled into `overrides.nix` and found out that `query.so` was coming from the `playground` plugin. Sure enough, when I don't include `playground` in my plugins, I get all of my parsers back (all parsers/grammars instead of just `query.so`).

I don't think it's an issue on my end because I've had those 2 plugins included for awhile now and didn't seem to have this problem before. Is this the intended behavior? Is this a known issue? @teto

~I still don't know what's causing the issue, but I think it might be due to the use of `lib.unique` (**edit:** or `buildEnv`) in the `vimUtils.packDir` function? Maybe the comparison is done based on the package name (as opposed to all the attributes/fields in the case of a normal attrset).~ **I think this essentially means that it is currently impossible to not run into this bug when you use 2 or more vim plugins which specify treesitter grammars as a dependency.**

**Edit:** I think I figured out the cause of the issue/bug. The use of `lib.unique` (in `vimUtils.packDir`) when creating the pack dir filters out all `nvim-treesitter` pkgs but one. The multiple instances of `nvim-treesitter` compare equally because the grammars are specified via `passthru`. So, you end up with a more-or-less random collection of grammars depending upon which vim plugins you use/install (unless there is no more than one plugin specifying grammars). My apologies if this isn't related to the issue in the OP. I probably should have just created a new issue for this. @teto

> [!NOTE]
> I use a flake-based setup which follows `nixpkgs-unstable`. Neovim and all of my plugins are installed via nix, and I use the newer "unstable" wrapper. When I say that the parsers are missing, I mean that they are entirely missing from the `pack` dir and nvim fails to load them (e.g. for syntax highlighting) and emits a `no parser` error message.
