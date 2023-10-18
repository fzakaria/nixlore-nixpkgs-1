From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-image: remove populateFirmwareCommands in favor of firmwarePartitionContents
Date: Wed, 18 Oct 2023 22:30:55 +0000
Message-ID: <261857.rc1364632553@nixpkgs.nixlore.dev>
In-Reply-To: <261857.patch.9a6d8764bf98@nixpkgs.nixlore.dev>
References: <261857@nixpkgs.nixlore.dev> <261857.patch.9a6d8764bf98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261857#discussion_r1364632553
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -229,7 +244,7 @@ in
>  
>          # Populate the files intended for /boot/firmware
>          mkdir firmware
> -        ${config.sdImage.populateFirmwareCommands}
> +        cp -r ${config.sdImage.populateFirmware}/* firmware

```diff
-         mkdir firmware
-         ${config.sdImage.populateFirmwareCommands}
+         cp -vr ${config.sdImage.populateFirmware} firmware
```

We can remove the weird indirection here by directly using the path as the `firmware` directory.

Also, using `-v` helps situating issues later down the line, rather than silently doing things, but that's like, my opinion, not facts.
