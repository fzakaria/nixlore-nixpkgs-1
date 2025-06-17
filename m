From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: confusing warning with `--use-remote-sudo` -> `--sudo` transition
Date: Tue, 17 Jun 2025 17:58:55 +0000
Message-ID: <417609.c2981312803@nixpkgs.nixlore.dev>
In-Reply-To: <417609@nixpkgs.nixlore.dev>
References: <417609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417609#issuecomment-2981312803
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to be clear, what is happening here:
- `nixos-rebuild` (and `-ng`) has this feature called "re-exec" that basically builds a newer version of `nixos-rebuild` and switches to it before running the commands. This allow it to support any bug fixes before switching to the new system
- after #415640, you will automatically use `nixos-rebuild-ng` if you're using `unstable`, so if you update your system you will switch to `nixos-rebuild-ng` automatically and thanks to re-exec, you will run the switch with `nixos-rebuild-ng` too, even if you are not actually using `nixos-rebuild-ng` yet
- `--fast` ignores the re-exec process, this is why you're not seeing this warning anymore since this comes from `nixos-rebuild-ng` (not `nixos-rebuild`)
- `nixos-rebuild-ng` introduced `--sudo` and deprecated `--use-remote-sudo` because `--sudo` now works anywhere
- warnings in `nixos-rebuild-ng` are warnings: they don't mean the feature is not working, it is just to educate users to stop using the old flag. While I will probably remove those deprecated flags in the future, this will not happen before the old `nixos-rebuild` is removed first, so there is always a migration path
