From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosMinimal: init - nixos with minimal modules
Date: Fri, 25 Apr 2025 17:03:56 +0000
Message-ID: <401751.c2830956760@nixpkgs.nixlore.dev>
In-Reply-To: <401751@nixpkgs.nixlore.dev>
References: <401751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401751#issuecomment-2830956760
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm concerned about the process and the seemingly arbitrary nature of the module set here.

For instance `nixpkgs/misc.nix` has a smaller alternative in the form of `nixosModules.readOnlyPkgs` in `flake.nix`, and in theory you don't even need a module for it at all.

I think a more "decidable" approach is to begin with the absolute minimum, which is `nixpkgsFlake.lib.nixos.evalModules`, and then only add the smallest common intersection of some very minimal use cases, while also reviewing whether any of the modules that are loaded are actually minimal for their purpose. Rather often, they are not, containing definitions that serve other modules or other use cases that are not relevant. Maybe it's ok to have `system.build.toplevel` even if some use cases don't need it, but I'm only 95% convinced.
An example of a minimal use case would be to generate a docker image with a NixOS-derived `/etc`, which doesn't need most of the modules listed. (I don't think that code ever made it into master, but you can find it in https://github.com/NixOS/nixpkgs/pull/148456/files#diff-730cb9cd318fb9539b54b5501b42359537f7e3280864257df2e1f73c58848cae)

Which goal are you pursuing?
It could be evaluation performance, in which case #372170 also helps - removing the bulk of `services` modules.
Or is it flexibility? E.g. upstreaming https://github.com/arianvp/server-optimised-nixos?

If flexibility is what you're going for, I believe the only viable, sustainable approach is to turn each module or small set of modules into a project of their own, which is to say, having their own tests that are independent of all the other modules except the ones they import, and `meta.maintainers` (which already exists for NixOS modules, but is almost never used).
Imagine that, actual modularity!
