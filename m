From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: set `preferLocalBuild = true`
Date: Wed, 19 Nov 2025 15:07:05 +0000
Message-ID: <366991.c3553229291@nixpkgs.nixlore.dev>
In-Reply-To: <366991@nixpkgs.nixlore.dev>
References: <366991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366991#issuecomment-3553229291
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What differences can you identify between CI and local?

There isn't any other log output that I can see, only `builder failed with exit code 2`. Some programs use that code to mean "incorrect arguments", Bash uses it to mean "Misuse of shell builtins".

Is `wimpysworld/nothing-but-nix` doing something to the base OS? Can you try without that step?

Is Cachix set up the same way locally? It seems to be configuring `/home/runner/.config/nix/nix.conf` at the beginning of runs, does that file look correct?

---

This change should only affect you if `man-db` was previously being sent to a remote builder. Substitution should still take precedence over building, and local builds should still be built locally.
