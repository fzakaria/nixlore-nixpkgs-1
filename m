From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Include patches for SSH host key check in litestream
Date: Sun, 09 Mar 2025 11:07:55 +0000
Message-ID: <388411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388411
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now litestream is marked as vulnerable because of CVE-2024-41254 (The usage of the ssh.InsecureIgnoreHostKey() disables host key verification, possibly allowing attackers to obtain sensitive information via a man-in-the-middle attack.)

There are 2 patches for that available which implement ssh host key pinning

- https://github.com/benbjohnson/litestream/commit/f6c859061bfd7ccc2a21fcde3e9f0eb9ad98cd5e
- https://github.com/benbjohnson/litestream/pull/609

If these patches don't break existing setups then IMO it would be a good idea to include them and remove the vulnerability from meta.

CC @cideM

---
GitHub: https://github.com/NixOS/nixpkgs/issues/388411
