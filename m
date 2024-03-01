From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: twisted/constantly sha2sum mismatch
Date: Fri, 01 Mar 2024 21:07:31 +0000
Message-ID: <292658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292658
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
twisted/constantly fingerprint doesn't match the release tarball from github

### Additional context
matching fingerprint:
```nix
constantly = python-prev.constantly.overridePythonAttrs (oldAttrs: {src = pkgs.fetchFromGitHub {
                                                   owner = "twisted";
                                                   repo = "constantly";
                                                   rev = "refs/tags/${python-prev.constantly.version}";
                                                   hash = "sha256-yXPHQP4B83PuRNvDBnRTx/MaPaQxCl1g5Xrle+N/d7I=";
                                                 };});
```
the checksum in nixpkgs is https://github.com/NixOS/nixpkgs/blob/6c2d774353b67d381de0c4a44acffd29edf865ec/pkgs/development/python-modules/constantly/default.nix#L26
### Notify maintainers
@fabaff @mweinelt 
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292658
