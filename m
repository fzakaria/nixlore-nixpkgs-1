From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] make-derivation.nix: lib.warn if drv.__spliced missing
Date: Tue, 24 Oct 2023 07:06:05 +0000
Message-ID: <263082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263082
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should wait until after 23.11, but I'd like to try to merge it fairly promptly thereafter.

Right now when an unspliced package appears as a dependency, we just silently do the wrong thing, cross our fingers, and hope for the best.  This is the reason why troubleshooting cross compilation is such a headache.

This PR adds a `lib.warn` for this situation *when cross compiling*.  So we still do the wrong thing, but at least we tell the user that something is probably wrong.  The warning will also cause CI to fail.  I fixed about a dozen of these failures.  The `list-of-shame` provides an escape hatch for urgent situations.

The `list-of-shame` currently has (about) two dozen of these splicing failures; these are ignored in order to get CI to pass.  The idea is to get a check like this in place **to prevent even more of these bugs from occurring** while we work to eliminate the ones that are already there.  Since `lib.warn` causes CI failures this will prevent people from introducing any more of these bugs (or else force them to add their stinky deeds to the list of shame).

- [x] CI passes
- [x] No mass rebuild (14 packages rebuilt, due to fixing splice failures)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/263082
base-commit: b40035f472667e9e56805338f2577db2e1f5ca9e
