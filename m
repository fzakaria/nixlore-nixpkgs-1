From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should we run `.../node-packages/generate.sh` in batches instead of on every new package?
Date: Mon, 24 Jun 2024 00:05:59 +0000
Message-ID: <322064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322064
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we run [`pkgs/development/node-packages/generate.sh`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/generate.sh) in batches instead of on every new package?

Currently:
* The script takes about four hours to run ([source](https://github.com/NixOS/nixpkgs/issues/229475)).
* It can cause merge conflicts whenever a new `nodePackages` package is merged. ([look at all of these closed `nodePackages` PRs that had merge conflicts!](https://github.com/NixOS/nixpkgs/issues?q=label%3A%222.status%3A+merge+conflict%22+nodePackages+is%3Aclosed))
* The same updates are performed many times when multiple PRs adding to `nodePackages` are filed, wasting compute time.

If this is a bad idea, please tell me :) I'm not very familiar with `nodePackages`.

## Proposal

Run `node-packages/generate.sh` on a weekly (or other time period) basis (either manually or automatically), instead of instructing developers to run it when adding a new package.

Discourage developers from running the script when adding a new package.

### Considerations

Would the Node team become overwhelmed by this?

Should we automate the proposed process (sans merging)?

Is this even worth formalizing, considering that we [are actively phasing out packages in `nodePackages`](https://github.com/NixOS/nixpkgs/issues/229475)?

## Maintainers

Pinging @NixOS/node.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322064
