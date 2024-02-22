From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] atuin: small fixes
Date: Thu, 22 Feb 2024 22:41:34 +0000
Message-ID: <290719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290719
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

This is three unrelated things, happy to split anything that you think warrants discussions but I think t's small enough to get in together.

1/ atuin: Allow setting database.uri to null

When a password is required to connect to postgres using services.atuin.database.uri directly would make the password be written in the nix store, which is suboptimal.
Instead we can have the password in a file accessible only to root by having systemd read an EnvironmentFile directly, but we must ensure that this file has priority over the environment set.
Not setting the variable in this case is more straightforward.

If you know of another way to unset just a single enviironment variable I'll be happy to drop this, but otherwise the impact is minimal and this brings in a bit of flexibility.

2/ atuin: disable check-updates feature

We don't want phone home in nixos afak. Happy to gate this as an option...

3/ atuin: backport fix for bash-preexec

This is purely selfish as it took me a while to understand why atuin worked when I built locally from main branch on a laptop and it didn't register commands properly on my server... That'll get in next update at some point, so can just wait this out if it's a bother.


- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @SuperSandro2000 @Sciencentistguy @0x4A6F (maintainers)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/290719
base-commit: 53f519cddb0f1a4e78e4450933d1989103dc95ed
