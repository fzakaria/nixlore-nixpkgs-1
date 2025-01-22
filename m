From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Wed, 22 Jan 2025 18:11:18 +0000
Message-ID: <357523.rc1925760402@nixpkgs.nixlore.dev>
In-Reply-To: <357523.rc1885718787@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev> <357523.rc1885718787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#discussion_r1925760402
X-GitHub-Login: SigmaSquadron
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

It's really not a good idea to add custom bash software to the module system, especially when an external project would directly benefit from it. This should be merged into Disko, not NixOS.
