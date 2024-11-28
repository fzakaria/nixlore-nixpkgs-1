From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Thu, 28 Nov 2024 22:21:59 +0000
Message-ID: <359365.rc1862726328@nixpkgs.nixlore.dev>
In-Reply-To: <359365.patch.b5592e116529@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev> <359365.patch.b5592e116529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#discussion_r1862726328
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-common.nix b/nixos/modules/virtualisation/azure-common.nix
> @@ -13,36 +22,37 @@ in
> [...]
> -
> -    boot.growPartition = true;
> -
> -    fileSystems."/" = {
> -      device = "/dev/disk/by-label/nixos";
> -      fsType = "ext4";
> -      autoResize = true;
> -    };

I think removing this is a good change for the same reasons you already mentioned:

> * Moved image specific configs (namely file system configs and grub configs) out of `azure-common.nix`, because these settings are only intended for images generated using `azure-image.nix`. This will make `azure-common.nix` more generic so folks generating azure image using other methods (e.g. disko) can leverage it.

I had to override some of these with `mkOverride` in my own code because I used `azure-common.nix`; you change makes it cleaner.

However, this may be a breaking or unexpected change for some users, so you should add a NixOS release notes entry. You can also highlight some of your other improvements from the PR description in there. Probably people will appreciate it!
