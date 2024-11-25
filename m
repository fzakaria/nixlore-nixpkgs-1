From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/lib/test-driver:_fix_linting_after_compat?= =?utf-8?q?ibility_clean=E2=80=90up?=
Date: Mon, 25 Nov 2024 17:56:14 +0000
Message-ID: <359060.c2498682621@nixpkgs.nixlore.dev>
In-Reply-To: <359060@nixpkgs.nixlore.dev>
References: <359060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359060#issuecomment-2498682621
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When your change doesn’t depend on stuff already in `staging`, the correct thing to do is to base your change on `git merge-base upstream/master upstream/staging`. That way you get the closest thing to `master` that still merges cleanly into `staging`. (It would just be `master` if not for the delay of the periodic `master` → `staging-next` → `staging` merge job.)

Ah. I hadn't considered this. Right, this would make a lot of sense.

> Of course, that means that you don’t test your change against all the other changes in `staging` – for that, you simply need a Big Computer. (Have you considered requesting accounts on the community builders?)

I think the machine is actually big enough. I do have an account on the darwin community builder, too.

Will try the merge-base approach and see how that goes.
