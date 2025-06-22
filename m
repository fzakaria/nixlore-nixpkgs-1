From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: make build helpers able to use `finalAttrs` and actually use them
Date: Sun, 22 Jun 2025 12:25:10 +0000
Message-ID: <418706.c2994163270@nixpkgs.nixlore.dev>
In-Reply-To: <418706@nixpkgs.nixlore.dev>
References: <418706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418706#issuecomment-2994163270
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically it makes the overriding of attributes using `overrideAttrs` more powerful, since it now updates usages of the overwritten attribute as well. This currently only has diminishing returns because most extensions only use `version` inside `src`, and the latter (to my knowledge) has to be overwritten entirely anyway because the `hash` can't be updated independently, but it should allow for more improvements down the line.

As for getting this reviewed by a more experienced reviewer, I'm sure that whoever will end up merging the PR will also take a rough look to see if the changes make sense.
