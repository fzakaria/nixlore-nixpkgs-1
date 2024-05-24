From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phel: 0.13.0 -> 0.16.0
Date: Fri, 24 May 2024 20:12:59 +0000
Message-ID: <314348.c2130289619@nixpkgs.nixlore.dev>
In-Reply-To: <314348@nixpkgs.nixlore.dev>
References: <314348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314348#issuecomment-2130289619
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected and the issue comes from this commit...
```
❯ git bisect bad
9a5dcea39bd99e2b4f06a0b009f2d86f408ee561 is the first bad commit
commit 9a5dcea39bd99e2b4f06a0b009f2d86f408ee561
Author: Chemaclass <chemaclass@<redacted>>
Date:   Wed May 8 21:14:55 2024 +0200

    refactor: bin/phel

 bin/phel | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)
```
But I have the feeling that it's not the cause of the issue... going to bisect once again... hold on.
