From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undocker: 1.0.4 -> 1.2.2
Date: Fri, 10 May 2024 15:04:36 +0000
Message-ID: <310567.c2104771212@nixpkgs.nixlore.dev>
In-Reply-To: <310567@nixpkgs.nixlore.dev>
References: <310567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310567#issuecomment-2104771212
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I remain curious on why it needs `VSN=<...>` and why it can't pick it up from git, just like it does with sha1. But that's for another time.

It's due to rev-parse not liking the sparse checkout, which _could_ be fixed with:
```diff
-    hash = "sha256-oHMm6gz6XZaMzqWs4BaXmQpuHjOS6mHoqoI586uWYjw=";
-    leaveDotGit = true;
+    hash = "sha256-HLxzh9Vb2LAm26Gv/P+7g4iDUrHToW40n3czcEBjfts=";
+    deepClone = true;
```
...as fetching the entire Git repo here is definitely not an issue.

However, due to some quirk of how `fetchGit` functions, the Git index is empty, and thus it will treat the repo as dirty. My Nix experience ends there: I don't have a good, straightforward approach to making the git checkout clean :( I am sure one exists.
