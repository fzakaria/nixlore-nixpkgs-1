From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-check-by-name: make all github-driven checks locally reproducible
Date: Sun, 12 Nov 2023 01:04:51 +0000
Message-ID: <266937.r1726155989@nixpkgs.nixlore.dev>
In-Reply-To: <266937@nixpkgs.nixlore.dev>
References: <266937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266937#pullrequestreview-1726155989
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about this. The commands in the action aren't actually reproducible since they depend on the base branch and the channel. However, all the information to reproduce it is already printed decently in a markdown for each check: https://github.com/NixOS/nixpkgs/actions/runs/6837521847#summary-18593634536

How about adding a command like
```
pkgs/test/nixpkgs-check-by-name/reproduce.sh <base SHA> <tooling SHA>
```
Which then tests `HEAD` in the current Nixpkgs the same way as the action does. Ideally the action should also just use this command then.

Then the markdown can be changed to just tell users to run the command with specific flags.
