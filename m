From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: create erofs with hard-dereference flag
Date: Mon, 07 Apr 2025 11:44:37 +0000
Message-ID: <395494.rc2031064168@nixpkgs.nixlore.dev>
In-Reply-To: <395494.rc2025071891@nixpkgs.nixlore.dev>
References: <395494@nixpkgs.nixlore.dev> <395494.rc2025071891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395494#discussion_r2031064168
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -182,6 +182,7 @@ let
>            -L ${nixStoreFilesystemLabel} \
>            -U eb176051-bd15-49b7-9e6b-462e0b467019 \
>            -T 0 \

Yes, if you set it to 0. If the default SDE in stdenv (1980) is used, it will use clamping to ensure no file has a _newer_ timestamp than SDE. 

If SDE is set, the `TIMESTAMP_CLAMPING` mode is used
https://github.com/erofs/erofs-utils/blob/3689cbc2349bff05807d2f939146e92eb1bfaea1/mkfs/main.c#L1086

If `-T` is used, the `TIMESTAMP_FIXED` mode is used:
https://github.com/erofs/erofs-utils/blob/3689cbc2349bff05807d2f939146e92eb1bfaea1/mkfs/main.c#L1040-L1041

But the SDE is parsed after the flags, so if SDE is present, the `-T` will be overwritten:
https://github.com/erofs/erofs-utils/blob/3689cbc2349bff05807d2f939146e92eb1bfaea1/mkfs/main.c#L1209-L1217

And to make things even more complicated, they recently added two additional flags to tweak the `-T` behavior :upside_down_face: (but that doesn't matter for our use case, just fyi):
https://github.com/erofs/erofs-utils/commit/44ef438be514cb050ae037d197ff3312fb759050
