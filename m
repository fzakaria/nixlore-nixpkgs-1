From: "myguidingstar" <myguidingstar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chisel-server minimal service config segfaults
Date: Mon, 06 Jan 2025 11:39:39 +0000
Message-ID: <302327.c2572935762@nixpkgs.nixlore.dev>
In-Reply-To: <302327@nixpkgs.nixlore.dev>
References: <302327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302327#issuecomment-2572935762
X-GitHub-Login: myguidingstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chisel seems to use some system calls in @resources Group, removing the group from [SystemCallFilter](https://github.com/NixOS/nixpkgs/blob/5c7d6023851c0170c09faf9e798263adb584c891/nixos/modules/services/networking/chisel-server.nix#L101) works. My workaround:
```nix
  systemd.services.chisel-server.serviceConfig = {
    SystemCallFilter = pkgs.lib.mkForce "~@clock @cpu-emulation @debug @mount @obsolete @reboot @swap @privileged";
    CapabilityBoundingSet = pkgs.lib.mkForce "CAP_NET_BIND_SERVICE";
  };
```
