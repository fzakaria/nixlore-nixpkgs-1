From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_GitHub_Actions_eval_still_doesn=E2=80=99t_check_every_chann?= =?utf-8?q?el=E2=80=90blocking_eval_issue?=
Date: Mon, 12 May 2025 20:33:13 +0000
Message-ID: <393430.c2873918359@nixpkgs.nixlore.dev>
In-Reply-To: <393430@nixpkgs.nixlore.dev>
References: <393430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393430#issuecomment-2873918359
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be something that the [`lib-tests` workflow](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/lib-tests.yml) should check. But this workflow did **not** run in the PR in question - I would assume it would have caught it.

That's because the workflow runs:

```
on:
  pull_request_target:
    paths:
      - 'lib/**'
      - 'maintainers/**'
```

Only on changes to those folders.

Clearly some of those tests depend on `nix`, so we should probably just add `pkgs/tools/package-management/nix/**` to the list?
