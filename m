From: "Gurjaka" <Gurjaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.{qtile,qtile-extras}: Seperate to distint tests
Date: Tue, 01 Jul 2025 11:00:03 +0000
Message-ID: <421427.c3023408020@nixpkgs.nixlore.dev>
In-Reply-To: <421427@nixpkgs.nixlore.dev>
References: <421427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421427#issuecomment-3023408020
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One of(?) the tests seems to have timed out on ofborg.
> 
> Is the intent to add more assertions about the behaviors of the extras, or is it merely to make sure it still starts and performs basic functions despite having the extras? In the latter case you could use `imports` _at the test level_ to reuse all of the non-extras test file, and then succinctly add the extras. If you're going to add more assertions, such indirections are not worth it and a bit of duplication helps with clarity.

The main goal of this PR is to separate the tests because Qtile and Qtile-Extras are separate projects and should be tested independently. Currently, Qtile has its own flake and CI running nix flake check, but it’s common for those tests to fail if Qtile core is updated but Qtile-Extras isn’t synced yet (see https://github.com/qtile/qtile/pull/5302 and https://github.com/qtile/qtile/pull/5304).

We had two options:
1) Make a PR to nixpkgs to separate Qtile and Qtile-Extras tests — which is the ideal and more future-proof solution.
2) Use a temporary overlay in Qtile’s flake to ignore Qtile-Extras test failures, but that became tedious as it required constant updates.

Before this PR, I tried option 2, but it created unnecessary overhead because the existing tests assumed Qtile and Qtile-Extras would always be bumped together and tested jointly.

We discussed on Discord and agreed it’s better for Qtile not to depend on Qtile-Extras in passthru tests. The unified test setup was added originally by @Sigmanificient with good intent, but separating them makes maintenance cleaner and avoids these flaky failures.

So this PR is primarily about decoupling tests rather than adding more assertions about extras behavior.
