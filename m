From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature request] add `--system` argument support to `nixos-rebuild`
Date: Tue, 03 Dec 2024 16:40:21 +0000
Message-ID: <360406.c2515061753@nixpkgs.nixlore.dev>
In-Reply-To: <360406@nixpkgs.nixlore.dev>
References: <360406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360406#issuecomment-2515061753
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to give https://github.com/NixOS/nixpkgs/pull/344407 a fix and rebase soon.
Until then, feel free to copy and use this polyfill: https://github.com/nixops4/nixops4/tree/eval/nix/nixos/apply
And I do mean _copy_, because I'm rebasing and removing it in the near future (will probably appear in `main` in the same/similar dir though; just don't pin it).

As @thiagokokada suggests, it supports your workflow, where the last step is `sudo .../bin/apply switch` instead of manually calling `nix-env -p` and such.

`nixos-rebuild --use-substitutes --target-host` can already perform the last step for you, assuming your attic configured as a substituter on that system. (Otherwise it falls back to copying over SSH)
That workflow does evaluate the config twice, but it feels similarly simple/complex to me from a UX point of view.
Just another possibility, in case it's useful.
