From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docopts: install shell helper script
Date: Tue, 24 Feb 2026 21:11:59 +0000
Message-ID: <379864.c3954754441@nixpkgs.nixlore.dev>
In-Reply-To: <379864@nixpkgs.nixlore.dev>
References: <379864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379864#issuecomment-3954754441
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a [way to test](https://ryantm.github.io/nixpkgs/builders/testers/#tester-equalContents),or `installCheckPhase` / `checkPhase`. You can just source it in a script, call the script in an appropriate way but not have any of the deps in PATH and then see if it fails.

----

https://github.com/NixOS/nixpkgs/compare/master...con-f-use:nixpkgs:docopts_sh_store_paths <--- this is my alternative version of your changeset. Don't know if it's better, but it fails harder and earlier, if something in `docopts.sh` changed, and the problem with a bunch of lines of bash, as in your PR, is that they tend to have unforseen and hard to pinpoint bugs.

----

Edit: Just to be clear, we don't need to overthink this. I'll give my approval after that one comment about checking for new dependencies on update is added. The rest is just academical extra credit.
