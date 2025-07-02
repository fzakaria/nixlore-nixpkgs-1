From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] litestream: fix CVE-2024-41254 by adding SSH host key verification
Date: Wed, 02 Jul 2025 22:18:53 +0000
Message-ID: <421926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421926
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

This PR fixes CVE-2024-41254 in litestream by applying a patch from upstream that adds SSH host key verification support.

## Details

- Applies patch from upstream commit https://github.com/benbjohnson/litestream/commit/f6c859061bfd7ccc2a21fcde3e9f0eb9ad98cd5e by @benbjohnson
- Adds a new `host-key-path` configuration option for SFTP connections
- Removes CVE-2024-41254 from `knownVulnerabilities`
- Maintains backward compatibility when no host key is specified

## CVE Information

CVE-2024-41254: The usage of `ssh.InsecureIgnoreHostKey()` disables host key verification, possibly allowing attackers to obtain sensitive information via a man-in-the-middle attack.

## Testing

- Package builds successfully with the patch
- Patch applies cleanly to v0.3.13
- Package unit tests pass during build

Fixes #388411

---
GitHub: https://github.com/NixOS/nixpkgs/pull/421926
base-commit: 5a7fb8413774b4b3f2045738ea22fde0e8cb00bc
