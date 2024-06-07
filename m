From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Maximum allocated gid is 999
Date: Fri, 07 Jun 2024 14:33:41 +0000
Message-ID: <318025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318025
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this is a niche scenario, but if you try to create 600 groups with dynamically allocated gids, you'll get the error:

```
/nix/store/38hbyd1gwyszqslh3wycv5ly03dr75gj-update-users-groups.pl: out of free UIDs or GIDs
```

That's because [this line](https://github.com/NixOS/nixpkgs/blob/ff6ba36e9a349ea2bf86470eb3c10f0c9025a22b/nixos/modules/config/update-users-groups.pl#L80) seemingly arbitrarily caps gids at 999. I don't really see a reason for this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318025
