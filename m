From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: passthru.updateScript standardization
Date: Tue, 28 Nov 2023 15:08:24 +0000
Message-ID: <295028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295028
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Issue description**

Automatic package update scripts are rather fragmented. We have several ways of updating packages:
- `passthru.updateScript` is the most universal at the moment
- [nix-update](https://github.com/Mic92/nix-update/) is used by @r-ryantm, also calls `passthru.updateScript`. supports automatically updating certain `src` derivations
- maintainers/scripts/update.nix calls `passthru.updateScript`, but is underdocumented
- ad-hoc update scripts

**Questions**

- How do we handle multiple packages that need to be updated together (i.e package sets)?

**Goal**

Allow updating any auto-updatable package from a standard mechanism.

List of packages with non-standard update scripts:
- [sourcehut](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/sourcehut/update.sh)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295028
