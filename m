From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: build pyzfs Python module
Date: Sun, 03 May 2026 00:26:13 +0000
Message-ID: <293135.rc3177412686@nixpkgs.nixlore.dev>
In-Reply-To: <293135.rc3168948290@nixpkgs.nixlore.dev>
References: <293135@nixpkgs.nixlore.dev> <293135.rc3168948290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293135#discussion_r3177412686
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8949,6 +8949,12 @@ self: super: with self; {
>        }
>      )).py;
>  
> +  libzfs_core = toPythonModule (
> +    pkgs.zfs.override {
> +      enablePython = true;
> +    }
> +  );

Changed it to be two separate packages for the currently supported set of ZFS versions.
