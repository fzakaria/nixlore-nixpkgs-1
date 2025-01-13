From: "DonOregano" <DonOregano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dia no longer supports creating and opening gzipped .dia files
Date: Mon, 13 Jan 2025 18:17:01 +0000
Message-ID: <373513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373513
X-GitHub-Login: DonOregano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Using the latest stable channels in nixos the dia executable cannot open .dia files from older versions of dia.
Looking closer at the problem it appears to be that the latest version for some reason does not like the gzip compression of its own files. Enabling file compression in dia does not appear to do anything, either. It will not even save newly created files with compression.

Dia files have previously always been xml files that are compressed with gzip, and I can find no information about that having been changed.

So I would believe that somehow the dia in nixos has "lost" its ability to compress/decompress. Maybe a linking failure, or something like that?

## Steps to reproduce

Steps to reproduce the behavior:

1. Open dia
2. Go to File --> Preferences --> Diagram Defaults and enable Compress Saved Files
3. Draw something and save the file
4. Check if the file is XML or gzipped XML using your favorite text editor or "file"

## Expected behavior

The file should be gzipped xml file.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 24.11 (Vicuna), 24.11.713063.635e887b4852`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@7c6f434c @Aleksanaa @infinisil

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373513
