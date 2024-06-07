From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mujoco: improve derivations
Date: Fri, 07 Jun 2024 07:34:49 +0000
Message-ID: <317947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317947
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivations for mujoco can be improved:

- [ ] **Resolve revs of dependencies from the source**
       At present, we have to trawl through the commit history between releases to check if any dependencies were updated, and copy their revisions. It is easy to miss a revision change, and as a result of being out-of-sync with upstream, we might get different numerical results.
       These are all inlined in CMake-failes. We can probably regex them out. With this fix we can just bump versions and update hash like a regular package.
- [ ] **Properly package the Python package**
      The Python package derivation is based on the pypi tarball which is built via mujoco's CI. We should nixify this. I've hit a bunch of Python bugs and testing fixes with the current packaging requires a lof of manual work because the patches are not compatible with current `src`.
- [ ] **Use pinned `glm` rev**
       To ensure numerical compat. See [expression comment](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/applications/science/robotics/mujoco/default.nix#L121).
- [ ] **Document [this](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/development/python-modules/mujoco/default.nix#L74)**

Context via #317365.

-----

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317947
