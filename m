From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Towards better maintainer pings: Split up package sets into separate files
Date: Sun, 15 Jun 2025 16:30:01 +0000
Message-ID: <417010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417010
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Problem: No pings for non-rebuild-changes

Maintainer pings are currently based on a combination of changed packages, as determined by the Eval workflow, and touched files in a PR.

This has one serious drawback: Pure refactors or changes to `meta` only will never result in maintainer pings. But they should! If maintainer pings were only based on touched files and not rebuilds, this would not be a problem.

The reason why rebuilds are taken into account are certain package sets: Those that are managed in a single file. Two random examples are `hackage-packages.nix` and `vscode/extensions/default.nix`, but there are quite a few more. In this case, when touching this big file, the list of maintainers to ping is reduced by the rebuilt packages and thus more likely to be helpful. Not only to be helpful, but to actually enable pings in the first place, because we have a limit of 15 maintainers per PR. This means for the larger package sets, taking away the rebuild logic would essentially *disable* maintainer pings, because each change would cause a ping to *all* maintainers in that set, which is then > 15.

Unfortunately, this logic is also only approximate: It works well in a set like the vscode extensions, which, AFAICT, don't have any cross-references, thus don't cause cascaded rebuilds within the set. But for something like `hackage-packages` that's vastly different. A change to a single package can cause rebuilds for many reverse dependencies - and since a single file is touched, all of the maintainers of those will be pinged as well (or pings be disabled, if too many).

Ultimately, this makes maintainer pings very unpredictable and unreliable.

# Proposed Solution: No Eval for pings

Thus, I propose to change to "file touched only"-based maintainer pings. This will immediately solve the pure refactor / meta changes problem.

To enable good pings for package sets again, those must be **split up into separate files**. One file per package.

I think that's the only sensible way to improve the situation and has many other benefits, among which are:
- Makes CI simpler and quicker.
- Gives better diff of changes for those packages in GitHub UI - because the most important context (which package is touched) is immediately clear from the package name.
- Reduces chances for merge conflicts when touching different packages in a set.
- For *huge* files: Improves handling in editors like syntax highlighting etc. (try to open `hackage-packages.nix` - some editors choke on that)

What are the problems / challenges that I am not seeing, yet? Any blockers?

Which package sets would be significantly affected if we implemented the CI change *before* splitting up that set?

Pinging maintainers of some package sets:
- Dotnet: @corngood 
- Haskell: We already have an issue about this at https://github.com/NixOS/cabal2nix/issues/518
- Home Assistant: @mweinelt
- Jetbrains: @leona-ya
- Kakoune: @philiptaron 
- KDE: @K900 @NickCao @SuperSandro2000
- Neovim/Vim: @GaetanLepage @khaneliman 
- Perl: @stigtsp
- PHP: @aanderse @drupol @Ma27

*(I tried to get a selection of differently sized package sets, but didn't select all maintainers to reduce the number of pings with this issue)*

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417010
