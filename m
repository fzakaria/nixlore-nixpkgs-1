From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: create erofs with hard-dereference flag
Date: Wed, 02 Apr 2025 15:21:22 +0000
Message-ID: <395494.rc2025071891@nixpkgs.nixlore.dev>
In-Reply-To: <395494.patch.bd184be2728c@nixpkgs.nixlore.dev>
References: <395494@nixpkgs.nixlore.dev> <395494.patch.bd184be2728c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395494#discussion_r2025071891
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -182,6 +182,7 @@ let
>            -L ${nixStoreFilesystemLabel} \
>            -U eb176051-bd15-49b7-9e6b-462e0b467019 \
>            -T 0 \

Notice that the builder sets `-T 0`, but afaik, the SOURCE_DATE_EPOCH env has precedence over -T, so the clamping will happen on 1980 instead 1970, and for builds that non-deterministically touch files in the nix sandbox, this will lead to reproducibility issues, too. Solution would be to set SDE to 0.
