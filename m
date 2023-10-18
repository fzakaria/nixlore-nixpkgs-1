From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-image: remove populateFirmwareCommands in favor of firmwarePartitionContents
Date: Wed, 18 Oct 2023 22:31:46 +0000
Message-ID: <261857.rc1364634511@nixpkgs.nixlore.dev>
In-Reply-To: <261857.patch.9a6d8764bf98@nixpkgs.nixlore.dev>
References: <261857@nixpkgs.nixlore.dev> <261857.patch.9a6d8764bf98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261857#discussion_r1364634511
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -170,6 +184,7 @@ in
>  
>      sdImage.storePaths = [ config.system.build.toplevel ];
>  
> +    system.build.firmware = config.sdImage.populateFirmware;

```suggestion
```

We shouldn't make this any form of "API" any more than it is. Also `system.build` is kind of a weird bag of stuff, where we should carefully consider whether or not we need to add things into.
