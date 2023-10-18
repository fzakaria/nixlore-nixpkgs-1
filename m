From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grow-partition: Resize partition online instead of in initrd
Date: Wed, 18 Oct 2023 11:03:53 +0000
Message-ID: <261449.rc1363679952@nixpkgs.nixlore.dev>
In-Reply-To: <261449.rc1361201173@nixpkgs.nixlore.dev>
References: <261449@nixpkgs.nixlore.dev> <261449.rc1361201173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261449#discussion_r1363679952
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/grow-partition.nix b/nixos/modules/system/boot/grow-partition.nix
> @@ -16,29 +16,22 @@ with lib;
> [...]
> +        Type = "oneshot";
> +        RemainAfterExit = true;
> +        TimeoutSec = "infinity";
> +        SuccessExitStatus = "0 1";
> +      };
> +
> +      script = ''
> +        rootDevice="${config.fileSystems."/".device}"

I'm gonna keep the behavior as is I think. We could use `findmnt` or something but I don't really care myself as I'm using repart. (But that only works for GPT and not MBBR and most our cloud images are MBR)
