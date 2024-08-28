From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etebase-server: 0.13.1 -> 0.14.2
Date: Wed, 28 Aug 2024 09:25:39 +0000
Message-ID: <336721.c2314801174@nixpkgs.nixlore.dev>
In-Reply-To: <336721@nixpkgs.nixlore.dev>
References: <336721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336721#issuecomment-2314801174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commits should generally be done in a way that each of them works and compiles (as already written above). Sometimes it is not avoidable or only doable with extra work, then I personally think it is fine to skip that. Why is that desirable? For example when git bisecting it can throw you off if a commit doesn't work and make your debugging harder than necessary.
Especially if you need to change dependencies that should always be done in the update commit but e.g. updates to dependencies should be done before.

> It's two different logical changes

No, it isn't. For the update to work we must unpin pydantic. If we would just merge the update commit without the unpin it would be rightfully wrong and a good candida for immediate revert. We also can't separate the changes or reorder them.

> Please cite & link the relevant contribution guidelines or clarify that this is just a personal opinion.

That is common git knowledge on how to write a good history.
Also the documentation writes down broad rules that apply everywhere. It cannot be so specific that it covers every case that can come up in review. In question we find a consensus in the specific case and see what fits best and the doc looses.
