From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nixos tests build discrepancy
Date: Wed, 27 Mar 2024 18:37:17 +0000
Message-ID: <276816.c2023656109@nixpkgs.nixlore.dev>
In-Reply-To: <276816@nixpkgs.nixlore.dev>
References: <276816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276816#issuecomment-2023656109
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > My apologies I was not aware tests were invoked with how you described.
> 
> To be fair, there are several ways of invoking those tests. Sorry if my reply sounded harsh, that was not my intention btw!
> 

I didn't take your reply as being harsh and hope my reply doesn't come off as harsh either! I just wanted to state all of my assumptions about how these things work. I'm still somewhat new to all this so I appreciate being corrected about how these things work.

> > If you have an enumeration of tests that are broken, complete or not, it would be nice to have the list for a future change.
> 
> So, unfortunately a few tests don't work with `nix-build` already, but basically anything using returning an invocation of `make-test-python.nix` should be affected.

Ah okay. Probably good to leave this reverted as is then. I had briefly discussed this in element when I found it and there was a very light agreement that this might be warranted to change. Looking at things now I'm probably not comfortable enough with this portion of the repo to have suggested this change, sorry.

> 
> Regarding `kernel-generic.nix`: what I usually do is enumerating the kernels that have changed in the PR I'm currently reviewing. I.e. if 6.1 and 6.6 got updated, I do `nix-build nixos/tests/kernel-generic.nix -A linux_6_{1,6}`.

Ah okay this makes sense, thank you.

> 
> That said, didn't the issue happen because a few tests were invoking the function from `make-test-python` with `{}` (which you also fixed in here)? AFAIU that's the only case where this function is invoked w/o `system` being passed down.
> 

Yes that was indeed the cause of the issue here as far as I understand, and the attempt I did was to pass up the function without invoking it where possible for these cases that I found.

> Also, just as a general recommendation, I'd suggest to not use the flake-style interface here: as long as we don't have lazy trees, this means that on each change, a new nixpkgs will be copied to your store when invoking `nix build`. That doesn't invalidate the issue you've had of course and it's still worth fixing, but for active development on nixpkgs using the non-flake variant is probably more developer friendly currently.

Thank you for the advice. It's no wonder why some of these went unnoticed then.
