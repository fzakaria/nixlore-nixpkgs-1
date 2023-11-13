From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] doc: add note on which variables are effective for `runCommand`
Date: Mon, 13 Nov 2023 20:28:49 +0000
Message-ID: <267294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267294
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build log of the following won't output `foo` as one might expect, but the `$PATH` set by stdenv.
```nix
with import <nixpkgs> {}; runCommand "foo" { PATH = "foo"; } "echo $PATH; touch $out"
```
The first commit is a reformatting that does not change contents.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267294
base-commit: ea94f6b89327d96f0c23b61be473f020a7e73ab6
