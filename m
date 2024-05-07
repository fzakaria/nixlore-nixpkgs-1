From: "moontoaster" <moontoaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub configuration contains incorrect paths if the /nix directory is a bind mount
Date: Tue, 07 May 2024 20:54:53 +0000
Message-ID: <309912.c2099295510@nixpkgs.nixlore.dev>
In-Reply-To: <309912@nixpkgs.nixlore.dev>
References: <309912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309912#issuecomment-2099295510
X-GitHub-Login: moontoaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue can be completely bypassed through two options: `boot.loader.grub.mirroredBoots` and `boot.loader.grub.storePath`. They allow setting the path to /boot and /nix/store directly, bypassing the bind mounts. Setup 1 can be fixed with the following configuration:
```nix
{
  boot.loader.grub.mirroredBoots = [
    {
      devices = [ "/dev/sda" ];
      path = "/os/boot";
    }
  ];
  
  boot.loader.grub.storePath = "/os/nix/store"; # /nix/store by default
}
```
What's even better is that technically the `/boot` bind mount is no longer required, since you can set the `/boot` location directly.
