From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calc: malformed documentation file
Date: Mon, 13 Jan 2025 18:14:05 +0000
Message-ID: <373512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373512
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

```
$ LESS=-F nix run nixpkgs-unstable\#calc -- help usage
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash: line 2: less: command not found
```
And that's not an error happening in the moment. It's the actual contents of the help file:
```
$ cat $(nix build nixpkgs-unstable\#calc --no-link --print-out-paths)/share/calc/help/usage
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash: line 2: less: command not found
```

## Steps to reproduce

Steps to reproduce the behavior:

1. Run `calc help usage`. Seems to happen on both stable and unstable.

## Expected behavior

The proper help file should be present.

## Notify maintainers

@matthewbauer

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373512
