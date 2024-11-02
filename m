From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Document expected error handling for system.activationScripts
Date: Sat, 02 Nov 2024 19:04:07 +0000
Message-ID: <353199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353199
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

I want to add a NixOS module which configures an activation script using `system.activationScripts`. However, neither the manual nor the description of the option explain how activation scripts are expected to handle errors.

## Proposal

By checking into mutiple nix source files, I deduced following information which, if correct, should be reflected in the NixOS manual (or linked to):
- The activation script snippets are all embedded into a single bash script, without being embedded into a syntactic structure (e.g. function, subshell, …).
- A [`trap ERR`](https://www.gnu.org/software/bash/manual/bash.html#index-trap) is activated to catch failed commands, which is used to detect errors in the execution to report them afterwards. However, the execution of the the current snippet is still continued.
- Utilizing the trap, for each activation script the last catched error code is outputed as a warning. The execution of the following activation scripts is continued.
- For warnings, there is a predefined `warn` function.

So IMO following recommendations arise:
- As the activation process is vital and should not be aborted, using anything which may exit the whole activation script must not be used.
- If you want a custom error handling process (e.g. for aborting your activation script snippet), its probably best to embed your script into an explicit subshell or so.
- In case of multiple commands not (strictly) depending on each other, and so further execution in case of an error is no problem, no special handling or error catching is required, as such errors are catched & reported by the trap.

If anyone of my points here is incorrect, please comment.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353199
