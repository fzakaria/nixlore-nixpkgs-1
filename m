From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell binaries with excessive closure sizes on aarch64-darwin
Date: Fri, 07 Jun 2024 13:35:24 +0000
Message-ID: <318013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318013
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you may remember from #140774, GHC on aarch64-darwin can't properly eliminate dead code, leading to a lot of references if `Paths_` modules are involved that may not be necessary.

A common case is that binaries that depend on other libraries that use a `Paths_` module will incur a reference on that library's `out` path despite being statically linked against the library (even though the reference itself is dead code). On other platforms (even x86_64-darwin) GHC is able to eliminate such references, but not on aarch64-darwin. For such packages, `justStaticExecutables` is practically useless since GHC is pulled in transitively.

@9999years has contributed an extra check to `justStaticExecutables` which prevents this scenario (#304352). As a consequence, a few packages are broken on aarch64-darwin. In the interest of landing the bundled changes from `haskell-updates` soon, I'll disable `justStaticExecutables` for the following packages on aarch64-darwin since it wasn't doing much anyways:

- [ ] bench @Gabriella439 
- [ ] hadolint
- [ ] haskell-ci
- [ ] hci @roberth 
- [x] hercules-ci-agent @roberth
- [ ] matterhorn
- [ ] nix-serve-ng
- [ ] oama @aidalgol
- [ ] hledger-web @maralorn
- [ ] shake @ncfavier
- [ ] stack @cdepillabout 
- [ ] emanote (effective on all platforms since the reference was present everywhere) @srid

This will take effect when #315167 is merged.

Maintainers are encouraged to submit a workaround for the issue on aarch64-darwin via `remove-references-to` (which seems to be the only solution at the moment) and to reenable justStaticExecutables. Examples for such fixes are:

- https://github.com/NixOS/nixpkgs/commit/2901eb87d663306293047ada0e1ec72ec988df75
- https://github.com/NixOS/nixpkgs/commit/caa1c9699601fb63ccbccdb88aac6e2a1a6223f8

Please make sure these fixes are conditional to aarch64-darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318013
