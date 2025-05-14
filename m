From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 21:35:40 +0000
Message-ID: <406825.c2881638559@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2881638559
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, but now `release-checks` is triggering, so I guess it's also _after_ merge?

I don't understand what you mean by "after merge", I think. I thought you were talking about "hitting the merge button", but I now have a feeling you are talking about "which commit is this run on"?

`release-checks` is triggered, because you have this in the workflow file:
```
  pull_request:
    paths:
      - .github/workflows/release-checks.yml
```

That's why this job is running. But only in this context, not in the `pull_request_target` context - that will only happen once it's available on master already.
