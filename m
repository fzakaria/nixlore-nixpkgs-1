From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: make supportedFilesystems an attrset
Date: Mon, 19 Feb 2024 08:12:43 +0000
Message-ID: <289856.rc1494152615@nixpkgs.nixlore.dev>
In-Reply-To: <289856.patch.258b935d705b@nixpkgs.nixlore.dev>
References: <289856@nixpkgs.nixlore.dev> <289856.patch.258b935d705b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289856#discussion_r1494152615
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -246,10 +246,23 @@ in
> [...]
> +        (types.listOf types.str)
> +        (enabled: lib.listToAttrs (map (fs: lib.nameValuePair fs true) enabled))
> +        (types.attrsOf types.bool);
> +      description = lib.mdDoc ''
> +        Names of supported filesystem types, or an attribute set of file system types
> +        and their state. The set form may be used together with `lib.mkForce` to
> +        explicitly disable support for specific filesystems, e.g. to disable ZFS
> +        in an SD card image.

```suggestion
        with an unsupported kernel.
```

This is relatively bike-sheddy, but strives to make the docs coherent with what we're doing.

This is the actual reason for the `no-zfs` variants, the latest kernel is generally too new for ZFS.
