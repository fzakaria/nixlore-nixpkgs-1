From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meta attribute for automatic backports
Date: Sun, 07 Jul 2024 21:27:44 +0000
Message-ID: <325356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325356
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Some packages such as the Linux kernel or Firefox always require a port to stable.

It'd be great if the backport bot (or ofBorg?) could go over the commits titles, check the attr name before the `:` and eval their meta attribute (e.g. `meta.backportPolicy`) to figure out whether the commits/PR should be backported.

This would make it harder for these to fall through the cracks. That has happened to me on more than one occasion.

There are two ways of doing this:

1. If any of the commits have a package that needs to be backported, attempt to cherry-pick the entire PR
2. Only attempt to cherry-pick the commits referencing the package with the backport policy

I'm partial to 1. for simplicity (simply add the label) but 2. could also be workable. The main difficulty with it would be that, often times, there is a commit in the PR that has a wider scope (i.e. a little refactor) but still closely related to the PR itself and therefore necessary. These would be missed by 2. and the cherry-pick would likely fail. We could make it possible to tag such commits for additional inclusion.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325356
