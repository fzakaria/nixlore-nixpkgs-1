From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.genAttrs: make argument's order curry-friendly
Date: Tue, 09 Dec 2025 10:41:11 +0000
Message-ID: <383812.r3556697183@nixpkgs.nixlore.dev>
In-Reply-To: <383812@nixpkgs.nixlore.dev>
References: <383812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383812#pullrequestreview-3556697183
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd vote against merging this, but with nuance:

The inconsistency you noticed is real; Yes it would have been better if genAttrs was designed with function-first from the start.

But the fix also creates new problems:

- Type-based dispatch is a code smell in Nix: it makes behavior implicit and harder to reason about
- Documentation becomes "this function accepts arguments in either order" which is inherently confusing for readers
- The currying benefit is theoretical: can you provide real-world examples where this would actually improve code? 

Without concrete use cases, we're optimizing for an imagined problem

If currying is needed, lib.flip is your friend:
The change to lib only makes sense if there are enough real-world benefits:

```nix
let mkAttrsFrom = flip genAttrs (name: mkConfig name);
   in mkAttrsFrom ["a" "b"] 
```
