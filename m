From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Mon, 03 Mar 2025 12:32:09 +0000
Message-ID: <381224.rc1977441840@nixpkgs.nixlore.dev>
In-Reply-To: <381224.rc1976259747@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev> <381224.rc1976259747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#discussion_r1977441840
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs-appliance-debian/package.nix b/pkgs/by-name/li/libguestfs-appliance-debian/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    # virtualization. Therefore we have to force software virtualization.
> +    LIBGUESTFS_BACKEND_SETTINGS = "force_tcg";
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      libguestfs-make-fixed-appliance $out
> +      ${qemu-utils}/bin/qemu-img convert -f raw -O qcow2 $out/root $out/root.qcow2

I've switched to using the qemu-img from debian since it's already being pulled in by libguestfs-tools anyway.
