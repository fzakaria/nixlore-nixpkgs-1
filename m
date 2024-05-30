From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/meta: Mention --version as a good usecase for installCheckPhase
Date: Thu, 30 May 2024 13:15:03 +0000
Message-ID: <315616.r2088236351@nixpkgs.nixlore.dev>
In-Reply-To: <315616@nixpkgs.nixlore.dev>
References: <315616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315616#pullrequestreview-2088236351
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The general sentiment makes sense to me: this test is useful and not resource-intensive, so it seems helpful to execute it as part of the 'main' build.

Great I'm glad you agree.

> This begs the question whether we should remove `testVersion`, as that now seems duplicate. I think it still makes sense to keep it, to catch issues where the program incorrectly relies on something that is only available in the build environment.

Definitely I don't think the right thing to do now is to iterate all usages of `testVersion` and replace them with `installCheckPhase` - that would create too many rebuilds and it needs to be tested manually. Perhaps though, we can only remove the documentation? Which is here BTW:

https://github.com/NixOS/nixpkgs/blob/340d46ceac0640399b3618b52874ce6f5dbf30cf/doc/build-helpers/testers.chapter.md?plain=1#L119-L166
