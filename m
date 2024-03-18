From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [solved] Unable to mount partition with specific UID since 6.8
Date: Mon, 18 Mar 2024 09:06:53 +0000
Message-ID: <296851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296851
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm unable to mount btrfs partition with a specific UID.

### Steps To Reproduce
Steps to reproduce the behavior:
1. configure a subvolume with a uid:
```
 fileSystems."/home/alex/.cache" = {
    options = [
      "noatime"
      "autodefrag"
      "uid=1000"
    ];
  };
```
2. `nixos-rebuild boot --upgrade`
3. `reboot`
4. does not work

### Expected behavior
Was working properly the 07/03; did not change anything in my system configuration; just try to build/update.

### Additional context
All file / outputs are here: https://gist.github.com/Djabx/ef86c7b565559e2fa9a71b730d109a09

I've commented all volumes with an UID and I can boot properly.
But I need thoses volumes.

### Notify maintainers

@viric
@K900

### Metadata

My last working version:
```
# cat /nix/var/nix/profiles/system/nixos-version
23.11.5097.880992dcc006
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296851
