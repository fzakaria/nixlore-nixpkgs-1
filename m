From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Sun, 04 Feb 2024 11:41:01 +0000
Message-ID: <286176.rc1477294027@nixpkgs.nixlore.dev>
In-Reply-To: <286176.patch.1c1cfa073a80@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.patch.1c1cfa073a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1477294027
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -0,0 +1,151 @@
> [...]
> +      type = lib.types.attrsOf (lib.types.submodule [ overlayOpts ]);
> +    };
> +
> +  };
> +
> +  config =
> +    let
> +      overlayFileSystems = lib.filterAttrs (_name: fs: (fs.fsType == "overlay")) config.fileSystems;

Shouldn't this be filtered on something like `fs.overlay.lowerdir != null` or something? People will still have their own `fileSystems` with `fsType = "overlay"` that they made before this API existed.
