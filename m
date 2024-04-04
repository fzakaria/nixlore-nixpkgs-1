From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Thu, 04 Apr 2024 00:58:42 +0000
Message-ID: <293838.c2035891185@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2035891185
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i thought you wanted to not implement it _in nixpkgs_.
> 
> guess what, if you move the code somewhere else, it still exists!

This isn't the gotcha that you think it is, so the attempt at a dunk isn't exactly going to be convincing.

What you would be testing if this logic were in Nixpkgs is not the correctness of the logic itself. The logic is pretty dang simple—use `meta.repository` if it exists, and use `src.meta.repository` if it doesn't, and adjust for lists appropriately. That's a function that could be unit tested very easily, but it's not what we're discussing, I think. It seems to me that when you say you want the correctness tested in Nixpkgs, what you want to ensure is that _every derivation in Nixpkgs_ has a `src` that can be accessed in this way, across all platforms and under any other weird conditions. That's hard to test and hard to guarantee going forward.

I'm proposing not making that change to the expectations around `src`. Implement the trivial function elsewhere. If you plan on using it in multiple places, stick it in a library. Maybe it even deserves to live in `lib`. So yes, that code still exists! And you can test it if you want! What won't be tested, because it won't change, is that `src` can be accessed in all the contexts that you might want `meta`. If consumers try to access `src` in those contexts, they can fail and recover from the failure in whatever way is appropriate for them, because that's not Nixpkgs's concern.
