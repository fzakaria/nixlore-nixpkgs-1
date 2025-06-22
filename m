From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: manage first-time contribution labels
Date: Sun, 22 Jun 2025 19:37:05 +0000
Message-ID: <417916.c2994397893@nixpkgs.nixlore.dev>
In-Reply-To: <417916@nixpkgs.nixlore.dev>
References: <417916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417916#issuecomment-2994397893
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is another failure in https://github.com/NixOS/nixpkgs/actions/runs/15808839815/job/44559638855:
```
Error: Labeling PR #419045 failed.
TypeError: after.filter is not a function
    at eval (eval at callAsyncFunction (/home/runner/work/_actions/actions/github-script/60a0d83039c74a4aee543508d2ffcb1c3799cdea/dist/index.js:35424:16), <anonymous>:194:27)
    at async Promise.allSettled (index 0)
    at async eval (eval at callAsyncFunction (/home/runner/work/_actions/actions/github-script/60a0d83039c74a4aee543508d2ffcb1c3799cdea/dist/index.js:35424:16), <anonymous>:208:2)
    at async main (/home/runner/work/_actions/actions/github-script/60a0d83039c74a4aee543508d2ffcb1c3799cdea/dist/index.js:35522:20)
Notice: Processed 1 PRs, made 6 API requests and downloaded 1 artifacts.
```
I don't know what that's about. It says `after.filter` which was the code *before* this PR. But the failure seems to have happend after the backport. I'm confused.
