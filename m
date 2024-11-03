From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: run shellcheck and shfmt on shell scripts
Date: Sun, 03 Nov 2024 20:54:17 +0000
Message-ID: <353490.c2453573764@nixpkgs.nixlore.dev>
In-Reply-To: <353490@nixpkgs.nixlore.dev>
References: <353490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353490#issuecomment-2453573764
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No objection against 2 spaces from my side, for now I went with 4, because that's what `.editorconfig` already has:
>
> https://github.com/NixOS/nixpkgs/blob/f946d3551215309b94d1fc50ea1b0e8e26ed2e95/.editorconfig#L38-L40

Yeah, I just figure if we’re doing a big reformatting commit that needs to go in `.git-blame-ignore-revs` anyway we might as well fix this inconsistency :)

> I guess adding `*.bash` should not be a problem. I wonder about the files **without** extension, though. Could it be that we have any of those, marked as executable with a bash shebang?

Yeah, `rg -g '!*.{sh,bash,md}' '^#!.*\b(ba)?sh\b'` turns up some candidates.

> I tried to leave all logic out of it - and it worked quite well. All settings are in config files. Similar to `nixfmt-check`, the CI job prints the command needed to fix this inside `nix-shell`. The commands are either `shfmt -w <path> ...` or `shellcheck <path> ...`. So it's **really** simple to call right now, not sure whether we do need a wrapper for that.

Fixing might be easy, but I think there’s still no easy command you can run locally to determine “will CI complain about my PR”, right? That’s what a script in `ci` would be nice for, as it would let people check their work before running CI, set up `pre-push` hooks, and so on.
