From: "hacklschorsch" <hacklschorsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Update systemd unit for Tahoe-LAFS
Date: Wed, 14 May 2025 21:33:43 +0000
Message-ID: <407172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407172
X-GitHub-Login: hacklschorsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Tahoe-LAFS service definition has issues:

  - It tries to create users without a group (a user cannot be created without a group so this fails at evaluate time) and doesn't use them to run tahoe, thus tahoe (would) run as root (if it wasn't too broken to actually start).  This PR uses one user per defined tahoe service. **POSSIBLY BREAKING**: You might have to `chown` your existing files if you somehow managed to run tahoe with the previous configuration.
  - It isn't compatible with the past few Tahoe-LAFS releases (the pidfile config does not work, non-pidfile running requires an extra parameter for tahoe not to exit directly after starting (cf. tahoe-lafs tickets [3921](https://tahoe-lafs.org/trac/tahoe-lafs/ticket/3921), [4036](https://tahoe-lafs.org/trac/tahoe-lafs/ticket/4036), [4159](https://tahoe-lafs.org/trac/tahoe-lafs/ticket/4159)))
  - It did make assumptions about the location of data and configuration in the file system hierarchy that (IIANM) aren't up to date with where NixOS usually puts things (under `/var/db` instead of using [systemd's `StateDirectory` facility](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html) - **POSSIBLY BREAKING**: If you ran tahoe with the earlier (defunct for quite a while now) service definition, this changing of locations means you have to rename/move your config and data.
  - It makes tahoe listen only on IPv4, not also on IPv6.

This PR integrates changes (hopefully all improvements?) that we already run in "production" (if you want to call it that, test grid is for testing things out) in the  Tahoe-LAFS public test grid ([information about that grid](https://tahoe-lafs.org/trac/tahoe-lafs/wiki/TestGrid#HowToConnectToThePublicTestGrid), [(all-Nix) configuration of that grid](https://github.com/tahoe-lafs/infrastructure/tree/main/testgrid.tahoe-lafs.org)) and fixes the tahoe service definition so one could actually run a tahoe service with it ([like we do](https://github.com/tahoe-lafs/infrastructure/blob/main/testgrid.tahoe-lafs.org/tahoe-lafs-testgrid.nix)).
 
## Things done

  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/407172
base-commit: f7ae121d8697afbe5167ad6dc1ad9196ad2a5403
