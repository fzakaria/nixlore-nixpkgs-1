From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hred: convert to finalAttrs, add binlore
Date: Fri, 27 Jun 2025 21:10:00 +0000
Message-ID: <419679.c3014359748@nixpkgs.nixlore.dev>
In-Reply-To: <419679@nixpkgs.nixlore.dev>
References: <419679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419679#issuecomment-3014359748
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose I should clarify a bit, for reviewers not familiar with `resholve` and `binlore`. There are 3 things that need to be verified about this PR:
- That the conversion to `finalAttrs` was done correctly without some kind of mistake.
- That the `binlore` passthru is properly formed and is picked up by `resholve`. You can test this by trying to use `hred` in a `resholve`-packaged shell script.
Try building something like this: `pkgs.resholve.writeScript "hred-test" { interpreter = lib.getExe pkgs.bash; inputs = [ pkgs.hred ]; } "hred --version"`
The build will fail with a complaint about missing lore on current nixpkgs, but succeed with this PR.
- That the assertion is actually correct. That is, that `hred` never runs any of its arguments as commands, and thus `resholve` doesn't need to worry about translating any of them to absolute paths. This is quite easy to see from `hred`'s `--help` output. It has a very simple interface, with no commands in sight.
