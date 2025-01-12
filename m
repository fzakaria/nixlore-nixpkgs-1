From: "robert-elles" <robert-elles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud: nextcloud-setup systemd service fails to start: Config file has leading content, please remove everything
Date: Sun, 12 Jan 2025 10:52:44 +0000
Message-ID: <373147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373147
X-GitHub-Login: robert-elles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On latest nixpkgs unstable nextcloud-setup systemd service fails to start with the following error message:
```
Jan 11 12:46:34 falcon systemd[1]: Starting nextcloud-setup.service...
Jan 11 12:46:34 falcon nextcloud-setup-start[1700]: An unhandled exception has been thrown:
Jan 11 12:46:34 falcon nextcloud-setup-start[1700]: Exception: Config file has leading content, please remove everything before "<?php" in config.php in /nix/store/l2xs7x8kcrfv9rsfa53wgvkrvr828gyz-nextcloud-30.0.>
Jan 11 12:46:34 falcon nextcloud-setup-start[1700]: Stack trace:
Jan 11 12:46:34 falcon nextcloud-setup-start[1700]: #0 /nix/store/l2xs7x8kcrfv9rsfa53wgvkrvr828gyz-nextcloud-30.0.4/lib/private/Config.php(40): OC\Config->readData()
Jan 11 12:46:34 falcon nextcloud-setup-start[1700]: #1 /nix/store/l2xs7x8kcrfv9rsfa53wgvkrvr828gyz-nextcloud-30.0.4/lib/base.php(89): OC\Config->__construct('/data/nextcloud...')
Jan 11 12:46:34 falcon nextcloud-setup-start[1700]: #2 /nix/store/l2xs7x8kcrfv9rsfa53wgvkrvr828gyz-nextcloud-30.0.4/lib/base.php(571): OC::initPaths()
Jan 11 12:46:34 falcon nextcloud-setup-start[1700]: #3 /nix/store/l2xs7x8kcrfv9rsfa53wgvkrvr828gyz-nextcloud-30.0.4/lib/base.php(1134): OC::init()
Jan 11 12:46:34 falcon nextcloud-setup-start[1700]: #4 /nix/store/l2xs7x8kcrfv9rsfa53wgvkrvr828gyz-nextcloud-30.0.4/console.php(28): require_once('/nix/store/l2xs...')
Jan 11 12:46:34 falcon nextcloud-setup-start[1700]: #5 /nix/store/l2xs7x8kcrfv9rsfa53wgvkrvr828gyz-nextcloud-30.0.4/occ(11): require_once('/nix/store/l2xs...')
Jan 11 12:46:34 falcon systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
Jan 11 12:46:34 falcon nextcloud-setup-start[1700]: #6 {main}
Jan 11 12:46:34 falcon systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Jan 11 12:46:34 falcon systemd[1]: Failed to start nextcloud-setup.service.
Jan 11 12:46:34 falcon systemd[1]: nextcloud-setup.service: Consumed 118ms CPU time, 51.2M memory peak, 40.7M read from disk.
Jan 11 12:48:37 falcon systemd[1]: Starting nextcloud-setup.service...
```
Nextcloud won't start up

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373147
