From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ladybird: darwin not built by github actions for PRs
Date: Mon, 03 Mar 2025 07:00:01 +0000
Message-ID: <386615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386615
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example: https://github.com/NixOS/nixpkgs/pull/379437 

I expect: github actions to try and build at least the darwin derivation(s), if not also the tests.

I observe: the darwin derivations not being built. e.g. https://github.com/NixOS/nixpkgs/runs/36802516057 

> The following builds were skipped because they don't evaluate on aarch64-darwin: ladybird, ladybird.passthru.tests

However when I evaluate the package locally (on a aarch64-darwin machine) it seems to work fine:

```
$ nix derivation show github:nixos/nixpkgs/pull/379437/head#ladybird
{
...
```

(The build itself is broken but that seems like a separate issue?)


pinging @fgaz but maybe others know more

---
GitHub: https://github.com/NixOS/nixpkgs/issues/386615
