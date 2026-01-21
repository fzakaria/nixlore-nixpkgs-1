From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.genAttrs: make argument's order curry-friendly
Date: Wed, 21 Jan 2026 19:26:25 +0000
Message-ID: <383812.c3780757469@nixpkgs.nixlore.dev>
In-Reply-To: <383812@nixpkgs.nixlore.dev>
References: <383812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383812#issuecomment-3780757469
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The inconsistency you noticed is real; Yes it would have been better if genAttrs was designed with function-first from the start.

Indeed, that's my main issue. Consistency is one of the most important parts of an API, and Nixpkgs has a pretty big one, which makes this point more significant. Having `flip`ped behavior for argument handling for _some_ (arbitrary) functions is very confusing to readers and to use in general. You must remember all the exceptions to the curry rule at the back of your head, or be forever attached to https://noogle.dev/ or other docs. Neither are ideal.


> Type-based dispatch is a code smell in Nix: it makes behavior implicit and harder to reason about

Yeah, it's pretty hacky and someone mentioned that, I didn't even know you can do this. Though, AFAIK, some other functions already (heavily) rely on this to work.

> Documentation becomes "this function accepts arguments in either order" which is inherently confusing for readers

IIUC, breakage in the (lib/core) API is death, so the only other way is to compromise. I'd just stick with the new and more consistent API (maybe add some deprecation period, idk). This will fix the confusion.

> The currying benefit is theoretical: can you provide real-world examples where this would actually improve code?

The prime(?) example is in the `flake.nix`. Technically, this fits your description perfectly.

> If currying is needed, lib.flip is your friend:

TIL, thanks.


> The change to lib only makes sense if there are enough real-world benefits:

I don't know how much stuff can be objective in the "real-world benefits" context, but depending on how much you are "pro functional programming" consistency/function-first thing can be enough to do the change. I.e., this change is somewhat subjective, so you can't do a clean cut decision (hence your "nuance").

> I'd vote against merging this

So, you're against it, but you create a "request changes" action. What changes do you request? I can nuke/deprecate the old behavior. Is this the only "explicit disapproval" action available?
