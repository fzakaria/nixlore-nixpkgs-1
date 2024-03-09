From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bootstrap process of cargo.nix is confusing
Date: Sat, 09 Mar 2024 03:59:23 +0000
Message-ID: <294419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294419
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
there are 4 phases:
1. build `cargo.override { auditable = false; }`
2. build `cargo-auditable.override { auditable = false; }`
3. build `cargo-auditable`
4. build `cargo`

nothing is ever given a different `name` attribute, so if you inspect the dependency tree of the derivations there will inexplicably be two `cargo` derivations with the same name and version, but different hashes

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294419
