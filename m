From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Fri, 19 Sep 2025 10:55:22 +0000
Message-ID: <421125.c3311739909@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3311739909
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be good to focus on the code change here.

First of all, I would say this one of the smaller concerns and this is mostly a policy question.

I am very sceptical that just adding computed values to `meta` based on already available information is worth it. In effect, the change presented here could be replaced by a `lib.guessPackageUrl` function. There is also no way to distinguish between manually entered or confirmed pUrls and automatically inferred ones.

The changelog entry also suggests to me that the idea here is to create the precedent that every package should have a pUrl and then expect maintainers to actually correct the entries lest their package have incorrect or at least suboptimal meta data.

purls benefit different users of Nixpkgs to a different degree, so I'm very much concerned about the question of maintenance. Throwing around the Nixpkgs Security Tracker is hardly an argument as it isn't finished yet, doesn't use purls and it is unproven that it would need purls for anything (in fact it could *easily* do the same computation as proposed here since it is Nixpkgs specific).
