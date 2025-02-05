From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Wed, 05 Feb 2025 20:05:29 +0000
Message-ID: <376988.c2637915349@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2637915349
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many things went wrong, but the biggest thing for me was, that I didn't know about those downstream copies of `nixos/nixpkgs` in e.g. nix-darwin or nixvim (I still don't know why they exist, this seems to indicate some architectural problem to me - you shouldn't need to copy code mostly 1:1 from nixpkgs, right?). If I had known about those, I'm sure I wouldn't have merged already. And from what I understand that affected most of the users.

I don’t know about NixVim, but you can think of (a subset of) nix-darwin as being a port of (a subset of) NixOS to macOS. A good number of our modules are copied from NixOS, adjusted to work on macOS and with the rest of our modules.

In the case of the Nixpkgs module, we could probably import it directly from NixOS, but in other cases this is often not directly possible (e.g. porting things from systemd to launchd) and even in the case of the Nixpkgs module there are some differences (we never had the deprecated `nixpkgs.{localSystem,crossSystem}` so we omit them, we have an option for the path to import Nixpkgs from as we lack the luxury of being in the same monorepo, and we track some stuff related to that for complicated legacy reasons), and we change all the docs to refer to nix-darwin rather than NixOS.

In that context, I think the copy‐paste is understandable; although the Nixpkgs module is one of the very few (or the only?) we could potentially reuse from NixOS wholesale, almost every other module that derives from NixOS code requires adjusting to work with a different OS that is not even entirely managed by nix-darwin.

> Agreed. I somehow had the impression that release notes would become mostly relevant for.. the next release, so I had assumed there to be time to write them - but clearly people are reading release notes while tracking unstable already.

There is also the [Breaking changes announcement for unstable](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574) Discourse thread, FWIW.

> Those will be very hard to achieve. In fact, I already found fixing `elaborate` way outside what I was able to do back when I started #303849. I still think I am not capable of doing that. Clearly, I am also still lacking the knowledge to work on the NixOS modules side of things - which is not really what I wanted to do anyway. The path to fixing top-level package sets just somehow lead me there accidentally...
> 
> My conclusion regarding composability of package sets: I won't pursue this again for now, because the base on the NixOS side is just not there, yet. We can't do it.

I hope you don’t get discouraged from working to make fundamental improvements. Not hesitating to roll back changes that cause problems shouldn’t lead us into stagnation and conservatism, because it means we have a good backup plan if something goes wrong. In general I think we should be more proactive to revert and reassess when changes cause problems, because otherwise we hold back evolution until we’re overly confident, precisely because we think we won’t quickly revert if it goes wrong. (Though I realize that in this case we’d already been through a cycle of that before it hit the channels and broke things on a wider scale, and that can be demoralizing.)

> Reducing things to their system double is actually not the idea. I somehow proposed that, because it seems like a good-enough fix for _most_ cases, especially on the NixOS-side: When running NixOS, you are much less likely to run obscure settings compared to when compiling via `pkgsCross` or other package sets.
> 
> The proper way to do it: You'll need to collect the inputs exactly and pass them forward. Not only the system double. That's the very reason why I am so opposed to `apply`ing the elaboration - this makes it really hard to get to those original inputs, but it shouldn't be.

Right. By “the inputs”, do you mean the raw value of `nixpkgs.hostPlatform`? It seems like that would be difficult to “tweak”: e.g. you have to handle both a string and an attribute set, and there are many non‐canonical forms that mean the same thing. I guess some of the magic to make this work is in your `mkCrossPkgs`/`mkHybridPkgs`?

Perhaps we want three layers: a convenience form for input, a “canonical” input form that has a consistent structure but contains values that can be varied freely and are as decoupled as possible, and the output form that is only for consumption rather than modification.

(FWIW, it may be that every time we want to “tweak the platform” we’re actually making a mistake, as @Ericson2314 alluded to; it’s a handy operation but perhaps not always a sensible one. The top‐level package sets do have the feeling of being a bit of a convenience hack to me – nice for quick use of cross‐compilation or alternative toolchains/libraries on the command‐line, but hard to define in a principled way – and they’re costly to instantiate which means we have to discourage their use within Nixpkgs. Unfortunately i don’t know what the right solution to all of this is. I’d really like it if we could use cross‐compilation more freely in Nixpkgs. I feel like for that case you usually want to wipe the slate mostly clean – e.g. it makes no sense to try and preserve the preference of Musl when instantiating a Nixpkgs with a macOS host platform – though you can also point to examples where the intuition points the opposite way.)

> One other thing that I proposed was this:
> 
> > You should be able to replace that with `config.nixpkgs.pkgs.stdenv.hostPlatform.system`.
> 
> This is just wrong. There's two cases we need to look at:
> 
> * Placing conditionals in your code, e.g. depending on `isMusl` or `isDarwin` or whatever - those should all go via `pkgs.stdenv`.
> * Passing on the nixos/nixpkgs options as discussed above. Those need to access the inputs, but there is no easy way to do that, yet. This applies to `linux-builder`. (I left out constructing the correct piece of code, which would include a few conditionals on `xxx.isDefined` and so on ...)

My feeling is that it might be nice if we can arrange it so that `nixpkgs.pkgs` always reflects the actually instantiated package set. e.g., it could be set to `config._module.specialArgs.pkgs or config._module.args.pkgs` whenever that wouldn’t be circular?
