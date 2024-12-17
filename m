From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Tue, 17 Dec 2024 03:01:15 +0000
Message-ID: <357523.rc1887831776@nixpkgs.nixlore.dev>
In-Reply-To: <357523.rc1885718787@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev> <357523.rc1885718787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#discussion_r1887831776
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/hot-resize.nix b/nixos/modules/services/system/hot-resize.nix
> @@ -0,0 +1,143 @@
> [...]
> +                "xfs"
> +                "btrfs"
> +              ];
> +              default = "ext4";
> +              description = "Filesystem type (supported: ext4, xfs, btrfs)";
> +            };
> +
> +            mountPoint = lib.mkOption {

Not sure what your intention is, having a dedicated program is much better than throwing random solutions everywhere, especially when you are trying to do a one shot job with a NixOS module thats gonna be persistent...
