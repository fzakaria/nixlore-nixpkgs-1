From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] treewide/nixos: remove `with lib;` part 6
Date: Wed, 01 Jan 2025 22:22:27 +0000
Message-ID: <337780.c2567164661@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780#issuecomment-2567164661
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I found out a couple things:

1. Evaluating all the NixOS tests is pretty effective at finding errors the new script makes.

Here's how that works.

On master:
```
time NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_BROKEN=1 nix-eval-jobs --workers 20 --force-recurse --impure --flake .#legacyPackages.x86_64-linux.nixosTests > ../baseline.json
```

Then, on the branch, rebase to the same master, then run the command, redirecting to a different file.

Then you diff them.

2. Every error has been an error of omission (the script should have changed something, but did not.)

For me as a reviewer of changes, this is pretty bad, since the failures won't show up in the diff -- they're elsewhere and have to be guessed at.

3. Every error has been under a `with`. This means the script is being way-laid by the same reason that we're removing these things in the first place -- they delay undefined variable errors until whatever that branch is gets evaluated, if it ever does.

Since not every module has a NixOS test, that means errors are likely to show up to real users and be quite inopportune.
