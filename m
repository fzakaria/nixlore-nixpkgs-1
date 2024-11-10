From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: pressure-vessel does not detect pre-generated locales
Date: Sun, 10 Nov 2024 01:41:03 +0000
Message-ID: <354887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354887
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Saw this in the Steam startup log today:
```
setlocale "de_DE.UTF-8": No such file or directory
pressure-vessel-locale-gen: Missing locale de_DE.UTF-8 (found in $LC_ADDRESS)
pressure-vessel-locale-gen: Generating locale de_DE.UTF-8...
pressure-vessel-locale-gen: Generated locale de_DE.UTF-8 successfully
pressure-vessel-locale-gen: Generating locale en_GB.UTF-8...
pressure-vessel-locale-gen: Generated locale en_GB.UTF-8 successfully
pressure-vessel-locale-gen: Generating locale en_IE.UTF-8...
pressure-vessel-locale-gen: Generated locale en_IE.UTF-8 successfully
pressure-vessel-locale-gen: Generating locale en_DK.UTF-8...
pressure-vessel-locale-gen: Generated locale en_DK.UTF-8 successfully
pressure-vessel-locale-gen: Generating locale en_US.UTF-8...
pressure-vessel-locale-gen: Generated locale en_US.UTF-8 successfully
pressure-vessel-adverb[3034680]: W: Container startup will be faster if missing locales are created at OS level
```
We are creating the locales but Steam/pressure-vessel apparently can't find them.

## Technical details

cc @K900 @mkg20001

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354887
