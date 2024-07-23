From: "MFlossmann" <MFlossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: Add ID mapping option to `containers.<name>.bindMounts`
Date: Tue, 23 Jul 2024 23:07:58 +0000
Message-ID: <329530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329530
X-GitHub-Login: MFlossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Ownership assignment for binds in containers is quite a hassle, when both host and container are supposed to access a directory. [One solution is to mirror container and host users, with the same UID](https://discourse.nixos.org/t/host-permissions-for-container-bindmount/30613/3). This is functional, but quite finnick-y and probably a bit too advanced for less experienced users.

One solution for this use-case [was added relatively recently](https://github.com/systemd/systemd/pull/30080) (256-rc2) by using the `owneridmap` bind option (see [systemd-nspawnd(1)](https://www.freedesktop.org/software/systemd/man/latest/systemd-nspawn.html#Mount%20Options) ). However, id-mapping isn't available as an option for `containers.<name>.bindmounts`.

### Proposal

Add the option `containers.<name>.bindmounts.<name>.idMapping` with the options outlined in [systemd-nspawn(1)](https://www.freedesktop.org/software/systemd/man/latest/systemd-nspawn.html#Mount%20Options) with the possible values:

- `noidmap`
- `idmap`
- `rootidmap`
- `owneridmap`

and add it to the `-bind=` option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329530
