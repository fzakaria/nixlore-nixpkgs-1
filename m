From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs-mount.service is not started in rescue mode.
Date: Tue, 05 Dec 2023 23:00:18 +0000
Message-ID: <272371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272371
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because `zfs.target` is only wanted by `multi-user.target`. It possibly should be wanted by `local-fs.target`? Otherwise file systems are not mounted in rescue mode. It's not really a big deal; it's just kind of weird.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272371
