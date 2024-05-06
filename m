From: "chaosbiber" <chaosbiber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: booting with bcachefs compression on is broken
Date: Mon, 06 May 2024 07:26:12 +0000
Message-ID: <309388.c2095350511@nixpkgs.nixlore.dev>
In-Reply-To: <309388@nixpkgs.nixlore.dev>
References: <309388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309388#issuecomment-2095350511
X-GitHub-Login: chaosbiber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this happening on my machine updating today. Sadly lacking time to debug further but gonna watch this and possible upstream issues for when I've got more time.

Updated 6.8.8->6.8.9 kernel, nixos-unstable, also with bcache root fs with **enabled encryption**.

Possibly relevant configuration:
```lua
 boot.kernelPackages = pkgs.linuxPackages_latest;

  fileSystems."/" =
    { device = "UUID=...";
      fsType = "bcachefs";
      options = [ "compression=lz4" ];
    };
```
