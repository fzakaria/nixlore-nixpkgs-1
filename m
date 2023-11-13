From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: woodpecker-*: 1.0.5 -> 2.0.0
Date: Mon, 13 Nov 2023 22:50:46 +0000
Message-ID: <267320.rc1391786826@nixpkgs.nixlore.dev>
In-Reply-To: <267320.patch.cf75c6f3a008@nixpkgs.nixlore.dev>
References: <267320@nixpkgs.nixlore.dev> <267320.patch.cf75c6f3a008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267320#discussion_r1391786826
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
> @@ -1,9 +1,9 @@
> [...]
>  let
> -  version = "1.0.3";
> -  srcHash = "sha256-P1ODGxHkrh8o+RMxxu7OCuHkShfLyQcF9KVNYw45T5A=";
> -  vendorHash = "sha256-j2C66oTv0RY8VGDEivrj/p2PtGAhrDhi9oBvNXATurI=";
> -  yarnHash = "sha256-TrcTc5svLLSedRC8gCwIBW7/mtHo+uSNZGImtRiVJ0w=";
> +  version = "2.0.0-rc.0";
> +  srcHash = "sha256-n4rJNBgOQV4rKoFirHW63q520HF8PYBmtwx7iEmht+E=";
> +  vendorHash = "sha256-/GOwsrYzVoYjJZ27sp/gzp1N3de6P16v+kHY1u1wTKs=";

Ah also, it looks like the update script is slightly broken. It doesn't update the `vendorHash` on the first run (I suspect because we haven't yet written the updated `version`/`srcHash` which are used implicitly in the `nix-prefetch` call).
