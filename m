From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetchurl: remove most mirrors
Date: Tue, 20 May 2025 16:11:10 +0000
Message-ID: <409110.c2895065769@nixpkgs.nixlore.dev>
In-Reply-To: <409110@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110#issuecomment-2895065769
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm very much in favor of this change, but it's a complete PITA to test it. @oxij made a stab at this in #391262 and I found it really hard to review -- I had to basically test all the users through `nix-build --check whatever.src`.

“fetchurl: remove unused mirrors” should be trivial after the relevant PRs are merged.

“fetchurl: remove most secondary mirrors” should be simple to review, since it only drops mirrors and clearly leaves canonical ones, unless you’re concerned that some of them may be out of date in a way that happens to preserve an old package. “fetchurl: remove unencrypted SageMath mirrors” similarly.

“fetchurl: use working mirror for OSDN” should also not be too bad, since you can see that the canonical mirror is dead anyway (and there are barely any users).

So it’s only the commits to use canonical mirrors that I can see causing an issue. I observed that the directory structure was clearly identical as far as I could see between the sites getting replaced, and that they’re what the relevant upstreams point to on their sites. In some cases there are even redirects. If there’s a specific change you’re worried about I can make suggestions on how to test it.
