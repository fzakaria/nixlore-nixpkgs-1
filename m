From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.genAttrs: make argument's order curry-friendly
Date: Thu, 27 Feb 2025 14:44:45 +0000
Message-ID: <383812.c2688171808@nixpkgs.nixlore.dev>
In-Reply-To: <383812@nixpkgs.nixlore.dev>
References: <383812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383812#issuecomment-2688171808
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @ElvishJerricco that this is confusing. I'd rather go the other way and have a convention of the form "return types can't depend on values". This helps with static analysis, evaluation performance and understanding. Though @roberth's https://github.com/NixOS/nix/issues/9050 goes in the opposite direction :thinking: 

How about this instead: Let's introduce a `lib.mapToAttrs` function that has the opposite argument order.
- `map*` indicates the standard order of a function, followed by the thing you apply it over
- The `*ToAttrs` indicates that it maps something that isn't already an attrs to something that is, making it fairly easy to grok and not be confused with `lib.mapAttrs`
