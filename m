From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Declare attrpaths using attrset nesting
Date: Thu, 28 Nov 2024 13:25:48 +0000
Message-ID: <359668.c2506126054@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668#issuecomment-2506126054
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I don't like the double conversion either.

I see this a first step towards making this attrset-based representation a viable way to declare attrpaths though. You have to keep in mind that this "standard" I just came up with is, to my knowledge, brand new.  
Once this is reasonably established (by way of this PR and simple usage in the most common scenario with `doRename`), we can think about refactoring the functions that handle attrpaths to make it the default representation instead of the old `listOf str` which would then only be usable with a transformation step.

I see that as an efficiency optimisation though. I haven't done any benchmarks but this doesn't smell like the sort of thing that would cause significant slowdown. Even if it did, attrpath declarations aren't *that* common and therefore rarely on the hot path I'd assume.

We could abstract this function I built even further by parameterising the function to "pack" a final value (currently `(n: v: [ (lib.nameValuePair n v) ]`) aswell as the function to combine multiple packed values (currently `concatMap`). That would allow you to choose which representation you want the function to construct from the get-go but I feel like that might be over-engineering it.  
I could try my hand at it though if you think it'd be worth eliminating the `listOf nameValuePair` intermediate format.
