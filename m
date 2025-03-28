From: "Petrusion" <Petrusion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/zfs module should have an option to load pool credentials into the kernel keyring
Date: Fri, 28 Mar 2025 11:41:47 +0000
Message-ID: <393986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393986
X-GitHub-Login: Petrusion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a PR #324918 to do this already, but apparently it had some merge conflicts and was abandoned.

Adding this would be a significant quality-of-life (and security) update for ZFS native encryption, as pam could then be used to automatically unlock gnome keyring (or kde kwallet etc.) on login.

Currently, users with encrypted zfs root have to use passwordless keyring/kwallet if they want to use gdm/sddm autologin. (otherwise, keyring/kwallet will ask for the password right after logging in)

LUKS already does this on NixOS, ZFS native encryption should too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393986
