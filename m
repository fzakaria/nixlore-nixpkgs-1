From: "xsyxnx" <xsyxnx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: geph5: GUI login fails with "missing field 'obfs_key'" error
Date: Mon, 23 Jun 2025 13:55:21 +0000
Message-ID: <419271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419271
X-GitHub-Login: xsyxnx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@penalty1083 @MCSeekeri 

## Problem
The geph5 package in nixpkgs-unstable has a protocol mismatch issue. When attempting to login through the GUI, it immediately fails with:
```
missing field 'obfs_key'
```

## Environment
- NixOS 25.05
- geph5 from nixpkgs (current version in repo)
- Installed via `environment.systemPackages`

## Steps to reproduce
1. Add `geph5` to system packages
2. Launch Geph GUI from application menu
3. Enter credentials in login screen
4. Error appears immediately

## Possible cause
The GUI client seems outdated compared to the server protocol expectations. The `obfs_key` field appears to be a new requirement not handled by the current client version.

## Suggestion
Update to latest upstream version or investigate if GUI and backend versions are mismatched in the current derivation.

As a new NixOS user, I'm not familiar with packaging yet, but happy to provide more debug info if needed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419271
