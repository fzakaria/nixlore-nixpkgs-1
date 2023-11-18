From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set pname, version and name correctly in buildFHSEnvBubblewrap
Date: Sat, 18 Nov 2023 09:49:50 +0000
Message-ID: <262506.c1817462052@nixpkgs.nixlore.dev>
In-Reply-To: <262506@nixpkgs.nixlore.dev>
References: <262506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262506#issuecomment-1817462052
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I appreciate wanting to change things for the better quickly, I do not believe there is a need to rush this. Besides, breaking changes are restricted right now anyways. If this has potential for wide-spread breakage, you'll have to ask the release maintainers whether they still want this.

> our first step is to change `appimageTools.wrapType2` to accept & forward `pname` + `version` instead of `name`, right?

That is my opinion, yes.

> I tested it and it broke several packages.

Broke several packages in what way?

We don't need to migrate every package at once; it's enough to build in the support and then migrate a few packages you use yourself.

Users/maintainers of the remaining packages can migrate them afterwards.

> Should I open a new pull request

You could but given we probably won't be using this solution, you can also re-use this one as it aims to fix the same issue. Up to you.

> * 1 commit that changes `wrapType2`
> 
> * 1 commit for _each_ package whose build is broken by the first commit

I'd make these two commits; one building in the support and one migrating a few packages you can reasonably verify to still work as expected.

You could also do that in one commit as there's no rule on this.

> IMHO, no commit should intentionally introduce breakage, so I'd make that one single commit.

I'd expect this change to be backwards-compatible; allowing both the old `name` pattern and the `pname` + `version` pattern.
