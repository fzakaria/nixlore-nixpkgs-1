From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix expandOnBoot=false and rigid path to nix-path-registration
Date: Tue, 10 Sep 2024 20:22:02 +0000
Message-ID: <341071.rc1752675244@nixpkgs.nixlore.dev>
In-Reply-To: <341071.patch.08afe03265c2@nixpkgs.nixlore.dev>
References: <341071@nixpkgs.nixlore.dev> <341071.patch.08afe03265c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341071#discussion_r1752675244
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -269,16 +275,25 @@ in
>          echo ",+," | sfdisk -N$partNum --no-reread $bootDevice
>          ${pkgs.parted}/bin/partprobe
>          ${pkgs.e2fsprogs}/bin/resize2fs $rootPart
> +      '' else "";

```suggestion
      '';
```
