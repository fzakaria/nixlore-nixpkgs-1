From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nox: Remove optional dependencies from testing
Date: Wed, 11 Dec 2024 10:03:31 +0000
Message-ID: <363779.c2535376642@nixpkgs.nixlore.dev>
In-Reply-To: <363779@nixpkgs.nixlore.dev>
References: <363779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363779#issuecomment-2535376642
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This reduces closure size and none of the optional dependencies seem to be critical for testing.

First of all, since we are talking about `nativeCheckInputs`, this is an incorrect statement, as these are not added to the closure, but are only build time dependencies. Please fix that in the commit message.

> My main motivation is to remove uv from the dependencies so updates can hopefully go to master instead of staging.

It is correct though that due to `nox`'s dependency on `uv`, changing `uv` causes a change to `nox`. Could you explain a bit better what is your motivation? You want to be able to change _which_ package and not go through staging? It seems you have managed to not go through staging in this PR..

Note @getchoo that now that the target branch is `master`, CI is green, so you should be able to unblock the PR.
