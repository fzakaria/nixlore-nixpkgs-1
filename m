From: "f0x52" <f0x52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bambu-studio package includes mcut README.md and LICENSE.txt
Date: Mon, 18 Mar 2024 10:03:01 +0000
Message-ID: <296864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296864
X-GitHub-Login: f0x52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After trying to include the new bambu-studio (very glad it already got packaged!) in my home-manager derivation, it failed with `error: collision between /nix/store/vbdv74i7zb9fdvnc5lgmq7zw36mzv216-fork-awesome-1.2.0-patch1/README.md' and /nix/store/cww8dpv9pqfpcidccyi7jkbv2fmgfb6g-bambu-studio-01.08.04.51/README.md'`. Failing due to this collision is a home-manger specific thing, but heard it's still bad practice for the package to have this file in the root.
When looking at the build output there's both a README.md and a LICENSE.txt that shouldn't be there:
```
ls /nix/store/7hgzjzci0hxcvjg4b13l0qv0zalpk1px-bambu-studio-01.08.04.51
bin  include  share  LICENSE.txt  README.md
```
What's weirder though is that the README.md is from mcut, a (nested?) dependency of bambu-studio, and I assume the license file is theirs as well.

### Notify maintainers
@zhaofengli

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296864
