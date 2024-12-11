From: "acmelabrat" <acmelabrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox breaks with kernel 6.12
Date: Wed, 11 Dec 2024 17:49:01 +0000
Message-ID: <363887.c2536693220@nixpkgs.nixlore.dev>
In-Reply-To: <363887@nixpkgs.nixlore.dev>
References: <363887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363887#issuecomment-2536693220
X-GitHub-Login: acmelabrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, with a broader search I found this one: 
https://forums.opensuse.org/t/warning-for-virtualbox-users-and-kernel-6-12/180892

It is about VBox 7.1, but it is apparently a 6.12 change and unrelated to VBox' version. Adding this to configuration.nix resolves the issue, while still keeping the KVM module enabled.
```
boot.kernelParams = [ "kvm.enable_virt_at_load=0" ];
```

This is still an issue as this is an extra step that is only necessary with 6.12, so my guess would be that the parameter should be added to 6.12 directly at install.
