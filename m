From: "0-a-9-5-6" <0-a-9-5-6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: immich-machine-learning: pytest in runtime closure
Date: Sat, 28 Sep 2024 15:34:18 +0000
Message-ID: <345124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345124
X-GitHub-Login: 0-a-9-5-6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Build `immich-machine-learning` on `master` (b89bdd0a6cb0b46f78384ccab26f55da1b5a4772) and when running `nix-tree $(realpath result)` I find the following in the runtime closure:

* `python3.12-pytest`
* `python3.12-pytest-asyncio`
* `python3.12-pytest-mock`

### Steps To Reproduce

### Expected behavior
pytest shouldn't be a runtime dependency

### Screenshots

### Additional context
Seems to be a regression, 2900bc2f17e60014977e10b283aa633fd68f3087 did not have this issue
Might be able to bisect this one, but it'll take a while

### Notify maintainers
@jvanbruegge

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
GitHub: https://github.com/NixOS/nixpkgs/issues/345124
