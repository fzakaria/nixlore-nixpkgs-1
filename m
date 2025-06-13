From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: galene: easier secure declarative way to set up groups
Date: Fri, 13 Jun 2025 12:56:22 +0000
Message-ID: <416440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416440
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the groups definitions contain secrets, they should not become part of the nix store.

We can probably configure the galene module with some securely-managed group files by pointing `groupsDir` to a derivation that consists of a number of symlinks to secrets files that'd be managed by something like `age`, but it'd be good to make that a bit easier - perhaps by introducing a `groupFiles` option and have the module take care of composing those into a directory?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416440
