From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset` should have a way to filter directories
Date: Sat, 02 Dec 2023 22:24:54 +0000
Message-ID: <271307.c1837268505@nixpkgs.nixlore.dev>
In-Reply-To: <271307@nixpkgs.nixlore.dev>
References: <271307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271307#issuecomment-1837268505
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That might work.

Here's another alternative though:

```
lib.fileset.withinDirectory "target" ./.
```

This would returns all files within subdirectories named "target". Does it satisfy the requirements?

1. :heavy_check_mark: Yes, it can stop the recursion early
2. :heavy_check_mark: Yes, this function should be fairly intuitive

The problem with this one is that it's not as powerful as a predicate anymore. If you wanted to only get files within directories like `foo...`, that wouldn't work.

But, I think that might be fine, all use cases I know of only need a constant directory name (like `target` or `tests`). If a more powerful function is needed later, we can still introduce that.

Would this work for you @JRMurr?
