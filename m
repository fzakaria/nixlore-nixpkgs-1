From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: don't silently ignore label when device is set
Date: Fri, 06 Dec 2024 08:54:35 +0000
Message-ID: <361418.c2522549269@nixpkgs.nixlore.dev>
In-Reply-To: <361418@nixpkgs.nixlore.dev>
References: <361418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361418#issuecomment-2522549269
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this change reaches the goal of providing a "clean" error message.

Example:

```
┃        error: The option `fileSystems."/home/notashelf/Media/Music".device' has conflicting definition values:
┃        - In `/nix/store/nr5nl3zwzl02x3rnikjbry3s5xy7bm1d-source/nixos/modules/tasks/filesystems.nix': "/dev/disk/by-label/Music"
┃        - In `/nix/store/k0dhwh76kdmpdn5wjza3grr34ghwy060-source/hosts/enyo/fs/external.nix': "/dev/disk/by-uuid/68a2203f-5ecd-4ddb-b66a-76eb8dcf328c"
┃        Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```

This implies a value has been set in nixpkgs itself and points me to `mkForce` while the issue is that I've set both `device` and `label`, and therefore the proposed solution will not remedy the issue. Maybe an assertion would fit better?
