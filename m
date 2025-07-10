From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: ignores uncomitted changes - different behavior from non-ng
Date: Thu, 10 Jul 2025 23:22:25 +0000
Message-ID: <424014.c3059498804@nixpkgs.nixlore.dev>
In-Reply-To: <424014@nixpkgs.nixlore.dev>
References: <424014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424014#issuecomment-3059498804
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce:
```ShellSession
$ cd `mktemp -d`
$ nixos-generate-config --flake --dir .
$ git init; git add -A; git commit -m 'initial commit'
$ nixos-rebuild build-vm --flake $PWD#nixos
$ nix-store -qR ./result | grep -c jujutsu
0
$ [make change now]
$ git diff
diff --git i/configuration.nix w/configuration.nix
index d742cbb..3a6a5b5 100644
--- i/configuration.nix
+++ w/configuration.nix
@@ -10,6 +10,8 @@
       ./hardware-configuration.nix
     ];

+  environment.systemPackages = with pkgs; [ jujutsu ];
+
   # Use the systemd-boot EFI boot loader.
   boot.loader.systemd-boot.enable = true;
   boot.loader.efi.canTouchEfiVariables = true;
$ nixos-rebuild build-vm --flake $PWD#nixos
$ nix-store -qR ./result | grep -c jujutsu
1
```
