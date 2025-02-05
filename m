From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Wed, 05 Feb 2025 18:19:48 +0000
Message-ID: <376988.c2637690579@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2637690579
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, I'd like to apologize to everyone who was affected by this PR.

I hope to learn from this for the future.

Many things went wrong, but the biggest thing for me was, that I didn't know about those downstream copies of `nixos/nixpkgs` in e.g. nix-darwin or nixvim (I still don't know why they exist, this seems to indicate some architectural problem to me - you shouldn't need to copy code mostly 1:1 from nixpkgs, right?). If I had known about those, I'm sure I wouldn't have merged already. And from what I understand that affected most of the users.

Most other things that went wrong.. I should have already known better.

> I have prepared a revert to limit the disruption

@roberth thank you for making the call. In the last couple of days, I wasn't able to convince, and was still torn on it, myself. I still believe the change itself is right and it's essentially impossible to avoid breakage, but I do accept that the way this has happened was not OK.

> * breaking changes should come with release notes

Agreed. I somehow had the impression that release notes would become mostly relevant for.. the next release, so I had assumed there to be time to write them - but clearly people are reading release notes while tracking unstable already.

> * breaking changes in core components should be handled with deprecation warnings

Agreed.

> * `nixpkgs.hostPlatform = "x86_64-linux";` should be accepted

I think it is and always was the case, right?
 
> * `nixpkgs.hostPlatform = lib.elaborate "x86_64-linux";` should be accepted with a deprecation warning

That's the right approach, yes.

> * `config.nixpkgs.hostPlatform` (the option value, not the definitions) should be in a canonical form, as much as possible
> 
> * either `lib.elaborate` should be idempotent, or we could use a similar function that canonicalizes a platform in a better way

Those will be very hard to achieve. In fact, I already found fixing `elaborate` way outside what I was able to do back when I started #303849. I still think I am not capable of doing that. Clearly, I am also still lacking the knowledge to work on the NixOS modules side of things - which is not really what I wanted to do anyway. The path to fixing top-level package sets just somehow lead me there accidentally...

My conclusion regarding composability of package sets: I won't pursue this again for now, because the base on the NixOS side is just not there, yet. We can't do it.

---

@emilazy 

> I’m worried about the idea that we should be reducing platforms to their double string when reading and adjusting them, which seems like it might get in the way of respecting platforms with the same system double string but more obscure settings changed and even reduce compositionality as a result?

Reducing things to their system double is actually not the idea. I somehow proposed that, because it seems like a good-enough fix for *most* cases, especially on the NixOS-side: When running NixOS, you are much less likely to run obscure settings compared to when compiling via `pkgsCross` or other package sets.

The proper way to do it: You'll need to collect the inputs exactly and pass them forward. Not only the system double. That's the very reason why I am so opposed to `apply`ing the elaboration - this makes it really hard to get to those original inputs, but it shouldn't be.

Passing on the inputs is also what I did in the reverted main commit of this PR, about the package sets. This worked very well and fixed all the package sets eventually.

One other thing that I proposed was this:

> You should be able to replace that with `config.nixpkgs.pkgs.stdenv.hostPlatform.system`.

This is just wrong. There's two cases we need to look at:
- Placing conditionals in your code, e.g. depending on `isMusl` or `isDarwin` or whatever - those should all go via `pkgs.stdenv`.
- Passing on the nixos/nixpkgs options as discussed above. Those need to access the inputs, but there is no easy way to do that, yet. This applies to `linux-builder`. (I left out constructing the correct piece of code, which would include a few conditionals on `xxx.isDefined` and so on ...)

My generic suggestion in the [comment above](https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2636064476) was even worse, because it wasn't even clear which of the two cases applied here.
