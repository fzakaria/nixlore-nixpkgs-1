From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plymouth: plymouth-switch-root-initramfs run on stage2 systemd
Date: Sun, 06 Apr 2025 11:38:19 +0000
Message-ID: <395008.c2781378692@nixpkgs.nixlore.dev>
In-Reply-To: <395008@nixpkgs.nixlore.dev>
References: <395008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395008#issuecomment-2781378692
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using flakes in your config? If you are then you can add another input to your flake.nix:

```
nixpkgs-plymouth.url = "github:andresilva/nixpkgs/andre/fix-plymouth-shutdown-initramfs";
```

Then you need to add this to your configuration:

```
{ nixpkgs-plymouth, .. }:

{
  disabledModules = [ "system/boot/plymouth.nix" ];
  imports = [
    "${nixpkgs-plymouth}/nixos/modules/system/boot/plymouth.nix"
  ];
}
```

This should use the updated module from my branch. I haven't tested this though, you might need to fix some things.
