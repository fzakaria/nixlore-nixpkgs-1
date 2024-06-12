From: "IntentionalEntropy" <IntentionalEntropy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Obsidian
Date: Wed, 12 Jun 2024 02:32:03 +0000
Message-ID: <319068.c2161988044@nixpkgs.nixlore.dev>
In-Reply-To: <319068@nixpkgs.nixlore.dev>
References: <319068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319068#issuecomment-2161988044
X-GitHub-Login: IntentionalEntropy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @s2514 regarding your first question about `lib`: note the first line `{ config, pkgs, lib, ... }:` this is a function head and therefore declares its arguments, here we have one argument which is a set that has to contain the entries `config`, `pkgs` and `lib` (the `...` means there may be be more entries in the set that will be passed as an argument to the function, but those are ignored) since your first line is missing the `lib` in the argument set, you didn't have `lib` in scope your `let-in`-block works, as you are now extracting the `lib` from you `nixpkgs_24_05_stable` binding. this is fine here, but you might want to add lib to the arguments so that you don't have to concern yourself with where you get it from as nix will then automatically take care of that for you
> 
> regarding your second message (and a bit more): you are correct in your assessment about what changed! obsidian released version 1.6.3 (this was updated in #318054) and since it's closed-source, we use their release tarballs when packaging it. The cause of a bit of confusion and this issue is the fact that due to build issues, the tarball has been changed which caused its hash to be different (this is exactly what hash functions are supposed to do, you can read up on the basics of them [here](https://en.wikipedia.org/wiki/Hash_function), they are an important thing in computer science, generally speaking. since nix values reproducibility a lot, we use a hash that is not solely based on the tarball itself (it's a bit more complicated) to determine whether a build input has changed. since this is the case here, the hash had to be updated, which happened in #318699. to be precise, it happened in commit [2265a2f](https://github.com/NixOS/nixpkgs/commit/2265a2fb24739a0c693da3ca16898c17ca855c5e) which you correctly deduced, this commit was requested to be merged into master with the accompanying pull request (this can be seen at the top). however, most users of nix don't target the master branch. doing so would mean that you'd have to build every program from source which you don't want to do. the nix foundation offers a service called [hydra](https://github.com/NixOS/hydra) which periodically builds all packages. the status can be observed [here](https://hydra.nixos.org), but it's very confusing due to its complexity, this is why tools such as https://nixpk.gs exist, where you can simply check how the status of a given pull request is. if a pull request has made it into nixos-unstable, that means that whatever it changed it is available from the nixos foundation binary cache so that you don't have to build it yourself. once the pr has made it into nixos-unstable, you'll simply have to update your channel and if you then rebuild your system, you'll have an updated and working version of obsidian!
> 
> i hope this explanation was helpful, of course there is way more to pretty much every part of this, but i've tried to connect the important bits to your questions and to give a baseline understanding of the things that have happened here. if there are any questions left, feel free to ask. we're always happy about new people being interested in this amazing project, no matter how immensely complex everything may seem at a first glance. i sincerely hope you were able to learn something from this admittedly lengthy text, that you'll have a good time learning nix and that you have a nice day ❤️

Thank you for taking the time to explain this!  I didn't notice that lib wasn't declared in my config vs his that makes more sense.

For the hash, can you explain and/or direct me to a resource for understanding how nix generates the hash? I thought it used a hash of the tarball but now I know my understanding there is incomplete.

As for what happened I want to check my understanding. Are you saying that the reason it broke was because a change was made to obsidian 1.6.3 which changed the hash, you created this pr with the updated hash about an hour later (thanks for that too btw that was fast as hell), and now people on every branch besides nixos-unstable are able to get it (because the binaries haven't been compiled for the new hash yet on nixos-unstable?)
