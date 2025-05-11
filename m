From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: add a `check` workflow on documentation
Date: Sun, 11 May 2025 09:52:34 +0000
Message-ID: <396914.c2869661993@nixpkgs.nixlore.dev>
In-Reply-To: <396914@nixpkgs.nixlore.dev>
References: <396914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396914#issuecomment-2869661993
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently, I moved `editorconfig-checker` and `keep-sorted` into the `treefmt` we already have. See #405684.

The idea is to run all formatters through a single interface - treefmt. Thus, new formatters like in this PR should not be added in new workflows, but as part of the treefmt configuration instead. This will make it possible to run them locally as well.

It would be important, though, to have **fast** formatters. `prettier` is not really fast. At work I used `yamlfmt` instead of prettier to format yaml files, which is **a lot** faster.

`biome`, the faster alternative to `prettier` [doesn't seem to support markdown](https://biomejs.dev/internals/language-support/), though. So not sure about that part.
