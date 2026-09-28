From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-serve: wrapper for SSH ForceCommand
Date: Mon, 28 Sep 2026 00:24:38 +0000
Message-ID: <413627.c5861225979@nixpkgs.nixlore.dev>
In-Reply-To: <413627@nixpkgs.nixlore.dev>
References: <413627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413627#issuecomment-5861225979
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A few code-specific comments, plus there are several references to "implementations" in the code and commit message here, and it's not at all clear to me whether this is meant to refer to SSH implementations, Nix implementations, or something else. I'd like the wording could be changed to make that explicit.

I've changed the wording to explicitly refer to Nix implementations.
 
> I'd also like this to have an escape hatch, possibly by setting `allowed-commands = null` or similar, that restores the previous behaviour. That means (a) if someone hits problems caused by this change, they can disable it easily, and (b) people using the bashless profile aren't forced to disable nix-ssh-serve.
> 
> I do think this warrants a release note, and IMO new NixOS tests would definitely be in scope for this PR.

a) this PR targets *master*, i.e. *nixos-unstable*. Before this hits production for anyone running stable, it will inevitably have seen a range of configurations and environments. Changes to NixOS modules do not generally come with rollback switches for the sake of "what if there was a bug". That said, `pkgs.nixosTests.nix-serve-ssh` exists.

b) unless I'm mistaken, the [existing code in this module is likely incompatible with the bashless profile as-is](https://github.com/NixOS/nixpkgs/blob/e158d9ed9b51c98974c5e66e1ba1c9e0255fecaa/nixos/modules/services/misc/nix-ssh-serve.nix#L64). I'm not generally against the idea, however nulling a list option seems like a very strange (read: unintuitive) way of handling this, and I'm personally averse to touching this code any more than I have to, given that it's been part of my infrastructure and working for *\*checks date\** more than a year at this point. I'd like to either get this PR merged, or close it.

I am ambivalent to a release note as there should be no observable change in behaviour of a system, other than it allowing `echo started` as a command. Any suggestion for the phrasing of such a release note?

> The above is what I'd want to see before this could be merged, but I'm also not convinced this is the right fix in the first place. If there are versions of Nix that need to be able to run shell commands like `echo started` before they can launch `nix-store` or `nix-daemon`, that seems to me like a problem that should be fixed with those Nix implementations rather than by making the configuration here more complicated.
> 
> Possibly this indicates I'm misunderstanding the problem, but if that's the case, I think the problem needs to be better explained in the commit message and/or code comments.

The [related Nix Discourse thread](https://github.com/NixOS/nixpkgs/pull/413627#issuecomment-2935867976) has more information on this matter.
TL;DR: at time of opening this PR, if you wanted to use Lix with the SSH serve module, you needed this patch, and the job of *nixpkgs* is to facilitate that unless a policy exists to only support CppNix.
