From: "paulmiro" <paulmiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jellyseerr config directory changed
Date: Thu, 09 Jan 2025 16:29:48 +0000
Message-ID: <372423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372423
X-GitHub-Login: paulmiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

A recent update to the module caused the default config directory for Jellyseerr to change from `/var/lib/jellyseerr` to `/var/lib/jellyseerr/config`. This causes the service to no longer find the existing config files and thus start the initial setup.

For setups in which the service is exposed to the internet (e.g. through a reverse proxy), this is a major security issue, as this allows anyone on the internet to go through the initial setup and thus gain access to the machine's local network.

## Steps To Reproduce

Steps to reproduce the behavior:

1. enable `services.jellyseerr` on any version of nixpkgs before https://github.com/NixOS/nixpkgs/commit/4b21c0c436e5623ff096ff647c5e4dee50fd0197
2. go through the setup process
3. update nixpkgs to any version after https://github.com/NixOS/nixpkgs/commit/4b21c0c436e5623ff096ff647c5e4dee50fd0197

## Expected behavior

Jellyseerr should still find the config files, and continue to run normally with the existing configuration

## Additional context

PR that caused this issue: https://github.com/NixOS/nixpkgs/pull/360844

This PR also bumped Jellyseerr's version to a new major release.
Had the config directory not changed, some existing setups might have run into an issue with the new way to authenticate the admin user against Jellyfin. This is expected, and a known breaking change in Jellyseerr, which is explained in its logs.

I personally believe the best course of action would be to set the default config path back to `/var/lib/jellyseerr`.
I would assume most users of the service have not yet updated to the new version, and those who did have either moved the data, and will quickly be able to figure out that they need to revert that change, or have not done so, and will simply be set back to the version of their config from before the update.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05.20250104.8f3e1f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/khbvilmsrv4l69nwd52h27j1mp44a0xi-source`

## Notify maintainers

@coonce
@camillemndn

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372423
