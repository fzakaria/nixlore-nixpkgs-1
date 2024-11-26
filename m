From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discussing the legality/viability of using the Wayback Machine to freeze proprietary download links
Date: Tue, 26 Nov 2024 18:43:36 +0000
Message-ID: <359366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359366
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a fair bit of packages currently in Nixpkgs that rely on the Wayback Machine to provide stable download links for reproducible builds in Nixpkgs: over 120 of them, in fact, in my local checkout of Nixpkgs, and over 140 if you count all Internet Archive services:

```console
$ rg -l web.archive.org | wc -l
122
$ rg -l archive.org | wc -l
143
```

This practice, to me, poses issues in both practicality and legality. The Wayback Machine, [as it has been proven](https://blog.archive.org/2024/10/18/internet-archive-services-update-2024-10-17/), is not impervious to extended periods of unavailability, nor does it offer any guarantees that snapshots of download pages won't ever be taken down or replaced. Additionally, it works by caching the download results on their servers which is then consumed by Nixpkgs, which might violate licenses behind non-redistributable proprietary software.

On the other hand, the Wayback Machine has proven to be essential in preserving abandonware and also backing up Nixpkgs's reproducibility guarantees, and it is not always possible to ask upstream to provide stable download links. Yet, is it really that great of an idea to say "we don't cache unfree software in Hydra", just to have it be cached on the Wayback Machine's servers instead?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359366
