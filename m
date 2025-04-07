From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/image/amazon: introduce
Date: Mon, 07 Apr 2025 10:29:45 +0000
Message-ID: <346940.rc2030952745@nixpkgs.nixlore.dev>
In-Reply-To: <346940.patch.6c9a6b20b493@nixpkgs.nixlore.dev>
References: <346940@nixpkgs.nixlore.dev> <346940.patch.6c9a6b20b493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346940#discussion_r2030952745
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/amazon-image.nix b/nixos/tests/amazon-image.nix
> @@ -0,0 +1,60 @@
> [...]
> +        device = "/dev/disk/by-partlabel/root";
> +        fsType = "ext4";
> +      };
> +    };
> +
> +    image.repart = {
> +      # OVMF does not work with the default repart sector size of 4096
> +      sectorSize = 512;

Maybe we should default this in the image? I expect many people booting using OVMF.
