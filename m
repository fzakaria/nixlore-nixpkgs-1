From: "cablespaghetti" <cablespaghetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sabnzbd: Can only ever run as user called "sabnzbd"
Date: Tue, 26 Dec 2023 23:06:28 +0000
Message-ID: <276994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276994
X-GitHub-Login: cablespaghetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the user and group configuration options do not carry through to the creation of the `/var/lib/sabnzbd` directory, as this is hardcoded to `sabnzbd` for the username. This directory has 700 permissions, meaning the service will not start if you try to run it as a different user.

https://github.com/NixOS/nixpkgs/blob/4ed0df40ea87766dda7ca5ff7095d9dd3cbd1370/nixos/modules/services/networking/sabnzbd.nix#L49C20-L49C27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276994
