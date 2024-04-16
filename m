From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: make `nixos-install` get along with root on ramfs
Date: Tue, 16 Apr 2024 03:56:59 +0000
Message-ID: <304422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304422
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/7f1c8f1b9071c77b81b62e3be62ef5e3d0c578ad/nixos/modules/installer/tools/nixos-install.sh#L138

This will create dir `tmp.RANDOM` under `/mnt` (which is the default mount point), since it contains random str, it could not be predicted and mounted. root on tmpfs users may mount it on `none` or `tmpfs` (as the default behavior `disko` does), and may cause some building phases ran out the memory.

Maybe adding a `nixos-install` cmd line arg to customize the `tmpdir`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304422
