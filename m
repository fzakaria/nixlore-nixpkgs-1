From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixosTests.gitlab
Date: Sat, 02 Nov 2024 01:26:36 +0000
Message-ID: <352963.c2452785143@nixpkgs.nixlore.dev>
In-Reply-To: <352963@nixpkgs.nixlore.dev>
References: <352963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352963#issuecomment-2452785143
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started bisecting for the commit that broke the test, but the large rebuilds make it quite slow

```
git bisect start
# status: waiting for both good and bad commits
# bad: [f00f17fe6a4d5d94ac704e922426e476c3b6c29e] signal-desktop: 7.29.0 -> 7.31.0; signal-desktop-beta: 7.30.0-beta.2-> 7.32.0-beta.1 (#352218)
git bisect bad f00f17fe6a4d5d94ac704e922426e476c3b6c29e
# status: waiting for good commit(s), bad commit known
# skip: [807e9154dcb16384b1b765ebe9cd2bba2ac287fd] icu76: 76.1rc -> 76.1 (#351275)
git bisect skip 807e9154dcb16384b1b765ebe9cd2bba2ac287fd
# status: waiting for good commit(s), bad commit known
# good: [807e9154dcb16384b1b765ebe9cd2bba2ac287fd] icu76: 76.1rc -> 76.1 (#351275)
git bisect good 807e9154dcb16384b1b765ebe9cd2bba2ac287fd
# bad: [0c016abe52679d4adabf4bd4779e20fb5bfb90c1] python3Packages.python-dbusmock: 0.32.1 -> 0.32.2
git bisect bad 0c016abe52679d4adabf4bd4779e20fb5bfb90c1
# bad: [1fbde8aa6d02bbbb5a91e477e731fc1349a33938] python3Packages.empy: 4.1 -> 4.2
git bisect bad 1fbde8aa6d02bbbb5a91e477e731fc1349a33938
```

from the error of `sidekiq-cluster` I'd assume 4dd40b15d8b5eac7870930f574669560b0630519 is the culprit
