From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/boot/systemd: enable tracefs
Date: Mon, 10 Mar 2025 17:02:29 +0000
Message-ID: <388751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388751
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tracefs` is a special-purpose filesystem in Linux used for tracing filesystem and kernel operations.

This was added to the kernel back in 2015 to replace debugfs. For security reasons, some system do not mount debugfs at all. Tracefs reduces the attack surface by allowing to trace without mounting debugfs. Additionally it provides features not supported by debugfs (such as calls for mkdir and rmdir

Debian and Arch Linux both enable this by default. RHEL 8 and later, they enable tracefs by default.

Closes https://github.com/NixOS/nixpkgs/issues/388743

Just enabling `tracefs` should be a non-breaking change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/388751
base-commit: 848c59f4f2e62ffc28141d500973bc255ef1a4d9
