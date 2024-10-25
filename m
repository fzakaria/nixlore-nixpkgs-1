From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k8sgpt: 0.3.30 -> 0.3.41; move to by-name
Date: Fri, 25 Oct 2024 04:33:29 +0000
Message-ID: <348479.c2436804567@nixpkgs.nixlore.dev>
In-Reply-To: <348479@nixpkgs.nixlore.dev>
References: <348479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348479#issuecomment-2436804567
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe a better approach to preserve the history of changes to the package would be to create 2 separate PRs.
> The first one to just upgrade the package, and the second one to move it to by-name.
> What do you think?

It's preferred to do all the things for a package in one PR (unless that change gets very big/complex). Updating a package and moving it to `by-name` is considered a simpler change. It's very common for a package to get updated, formatted, refactored in one PR.

Multiple PRs can complicate things for you and the reviewers. For example if you have PR B that depends on PR A, you either put all PR A's commits into PR B, but then you need to change something in PR A, and you need to also update PR B for that. Or if you only open PR B after PR A has been merged, the overall merge time will most likely be longer.
