From: "adamoudad" <adamoudad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add hmac-sha2-512 to default Macs for OpenSSH
Date: Mon, 29 Jul 2024 14:45:51 +0000
Message-ID: <330874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330874
X-GitHub-Login: adamoudad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Add `hmac-sha2-512` to default list of `services.openssh.settings.Macs`.

I recently faced an issue communication issue by SSH between my NixOS machine and my iPad, reported in this issue: https://github.com/mssun/passforios/issues/620

Adding `hmac-sha2-512` to the list of Macs of openssh solved the issue.

Furthermore, NixOS refers to recommended settings published by [mozilla](https://infosec.mozilla.org/guidelines/openssh#modern-openssh-67) which do include `hmac-sha2-512` in the default Macs for "modern" SSH server configuration.

Therefore, to solve compatibility issues with iOS, I suggest this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/330874
base-commit: fc5e08c73022f96cfeaefa2e087e8b713d47d201
