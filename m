From: "ethernet-gravy" <ethernet-gravy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ```onedrive v2.5.3``` service does not exist
Date: Sun, 08 Dec 2024 19:10:16 +0000
Message-ID: <363336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363336
X-GitHub-Login: ethernet-gravy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

It seems that the onedrive service does not exist. It possibly could be due to the fact that there are multiple onedrive packages in the ```/nix/store``` directory (see screenshots)

## Steps To Reproduce

Steps to reproduce the behavior:

1. ```services.onedrive.enable = true;```
2. ```systemctl --user status onedrive.service```
3. ```ls /nix/store/ | rg onedrive```
## Expected behavior

- There shouldn't be multiple onedrive hashes in the nix store
- The onedrive service should exist

## Screenshots

![image](https://github.com/user-attachments/assets/b86b7df0-1edc-4633-a363-ac561ad992bd)
![image](https://github.com/user-attachments/assets/8d6c9218-f4da-44a7-85aa-b2ac275339e4)
![image](https://github.com/user-attachments/assets/d40e31b5-7806-4788-9499-8470a37d922b)

## Additional context

I have had issues with this option before with there being multiple hashes in the nix store for the same version. Usually goes away after disabling the option, garbage collecting the nix store and then rebuilding with the option enabled. Not this time though.

If there are changes to the option/package derivation that need to be made to remedy this, I can do that and open a pull request. If this issue is not reproduced, I can share more details about my nix flake.
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.3, NixOS, 25.05 (Warbler), 25.05.20241207.22c3f2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/avxvalb7xf8x4avmrbcvn1vr5yy46kxs-source`

## Notify maintainers

@AndersonTorres
@peterhoeg
@bertof

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363336
