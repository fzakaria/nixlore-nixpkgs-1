From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] nixos/sudo-rs: cleanup
Date: Wed, 25 Oct 2023 23:55:03 +0000
Message-ID: <263471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263471
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Cleanup following #256491 partially reverting #253876 and creating a distinct `sudo-rs` module :
- simplify switching to sudo-rs to `security.sudo-rs.enable = true;` ;
- fixed & updated release notes, warned against caveats introduced by #256491 ;
- removed checks, configuration etc. not necessary since the split.

Also fix a bug: after the split, the sudo-rs module was setting
`environment.systemPackages = [ sudo ];`.  (The root cause is a bug in the o.g. sudo module,
but I'll submit a fix separately)


## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [x] Tested, as applicable:
  - NixOS test `sudo-rs`
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [x] (Module updates) Added a release notes entry if the change is significant
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/263471
base-commit: 5304b1a4eaee5234751103751c93d0d8533950b2
