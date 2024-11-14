From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: `substitute*` functions `--replace` -> `--replace-fail`
Date: Thu, 14 Nov 2024 21:23:53 +0000
Message-ID: <356002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356002
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Background
In nixpkgs, during builds, there are [functions available](https://nixos.org/manual/nixpkgs/stable/#fun-substitute) to find-and-replace strings and variables in package files. In the past, this has taken a single flag, `--replace`, followed by the string to find and the string to replace it with. Now, `--replace` is [deprecated](https://github.com/NixOS/nixpkgs/blob/0ac49d9f57ea8c668b43ff50be41bf330a8d1b79/pkgs/stdenv/generic/setup.sh#L980), and there are the `--replace-fail`, `--replace-warn`, and `--replace-quiet` flags, which do the same thing, but will either:

- `--replace-fail`: Fail the build with an error
- `--replace-warn`: Warn that the substitution was not successful, and continue the build.
- `--replace-quiet`: Do nothing if the replacement was not successful, and continue the build

However, as of writing(commit 0ac49d9f57), there are still ~7000 usages of the deprecated --replace flag in-tree. Therefore, steps should be taken to reduce this number, so that the flag can be removed in the future.

## Steps To Reproduce
`rg --stats -- '--replace '` to find all usages of --replace. 
Note the space after `--replace`, this prevents `rg` from matching any of the non-deprecated variants.

## Technical Details
* `--replace` currently uses the behavior of `--replace-warn`, so any automatic changes may start failing builds that were not failing previously. Therefore, steps should be taken to fix these failures when they come up
* Generally speaking, the best option for builds is `--replace-fail`, that way if a substitution is no longer needed or does not work, the build fails. There should be good reasoning for why builds need one of the other flags, please include it in commit/PR messages and comments in the code.
* These will cause rebuilds, so if you cause large rebuild counts, be sure to target staging with your PRs, as is normal practice. 
* While these shouldn't be breaking, if they are, please note it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356002
