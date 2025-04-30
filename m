From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Wed, 30 Apr 2025 01:12:42 +0000
Message-ID: <402079.c2840570970@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2840570970
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that https://github.com/NixOS/nixpkgs/pull/396958 is the fix for this. That has been merged into `staging-next`, so it should make its way into `master` over the course of the usual merge cycle.

The same patches were backported to `24.11-release` via https://github.com/NixOS/nixpkgs/pull/400401, but only for Node 18, 22, and 23. The rationale for omitting Node 20 in the backport is described in the PR description for #400401:

> it causes mass rebuilds on 24.11, and we want this patch to land sooner rather than later see https://github.com/NixOS/nixpkgs/pull/400290#issuecomment-2817335510.
