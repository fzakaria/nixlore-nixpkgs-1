From: "JonathanLorimer" <JonathanLorimer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: fix condition for readwritepaths
Date: Sat, 22 Feb 2025 02:42:08 +0000
Message-ID: <372164.c2675959817@nixpkgs.nixlore.dev>
In-Reply-To: <372164@nixpkgs.nixlore.dev>
References: <372164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372164#issuecomment-2675959817
X-GitHub-Login: JonathanLorimer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible that this could cause an infinite loop in a symlink (if you symlink your postgresql data dir)? I just upgraded nixpkgs and got this unpleasant error:
![1740191330_grim](https://github.com/user-attachments/assets/37cc2e97-abd0-4e46-9c0c-8b65d52db0ef)

I use this for symlinking to my "permanent" state directory:
```nix
  systemd.tmpfiles.rules = [
    "L /var/lib/postgresql - - - - /persist/var/lib/postgresql"
    "L /var/lib/iwd - - - - /persist/var/lib/iwd"
    "L /var/kolide-k2 - - - - /persist/var/kolide-k2"
  ];
```
