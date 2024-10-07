From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KiCad Error/Crash when saving Symbol or Footprint Libraries
Date: Mon, 07 Oct 2024 18:56:07 +0000
Message-ID: <347150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347150
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Apologies if this is repeated/known/user-error. My issue is KiCad erroring OR crashing when attempting to save symbol libraries. This involves simply opening the `Manage Symbol Libraries` menu, not changing anything at all, and pressing Ok. The observed behavior when pressing Ok is a long pause with the gui frozen (a couple seconds) followed by one of two things (I can't figure out what causes which one): _either_ a simple error dialog pops up saying "File Save Error - Error saving global library table - Permission denied", _or_ the entire kicad gui closes but the process stays open, frozen, and in a loop of consuming cpu and doing nothing. The strace logs (before I `kill -9`'ed it) in this case are 600,000 lines long of _just_ `poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN|POLLHUP}])` - not sure what that means. Happy to provide more strace info as well (its clear that during the Ok pause kicad is trying to obtain write access to files in the symbols dir in the nix store, all failing with EACCESS -1 ofc).

All I want to do is add symbols to my library. I don't even care if I have to add them project-local exclusively (like [this user did](https://discourse.nixos.org/t/add-user-library-folder-to-kicad-symbol-path/9098)), as I know the symbols are downloaded into the nix store and therefor read-only - but I can't do anything at all if the window crashes before even changing! Note that this does NOT occur with the flatpak

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install kicad-small (haven't tried non-small or unstable yet) for the first time
2. Open `Preferences`->`Manage Symbol Libraries`
3. Choose the default setting when asked about creating a new global symbol library table 
5. Press Ok, observe

### Expected behavior
The program does not error or crash when pressing Ok on the `Manage Symbol Libraries` menu

### Notify maintainers

@evils 

### Metadata
(tested on two laptops)
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.46-xanmod1, NixOS, 24.05 (Uakari), 24.05.20240828.ae2fc9e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/s6d8irfyp66lvy9kapbfp2ass36c8lfl-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347150
