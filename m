From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Sun, 02 Mar 2025 17:54:06 +0000
Message-ID: <381224.rc1976681476@nixpkgs.nixlore.dev>
In-Reply-To: <381224.rc1976258631@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev> <381224.rc1976258631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#discussion_r1976681476
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
> @@ -47,6 +47,11 @@ assert appliance == null || lib.isDerivation appliance;
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "libguestfs";
> +
> +  # It is advisable to keep the `libguestfs` and `libguestfs-appliance-debian`
> +  # packages in sync to prevent issues like https://github.com/NixOS/nixpkgs/issues/280881.
> +  # In particular, this package should be updated only after the update in
> +  # question lands in Debian testing (see `libguestfs-appliance-debian` package).

Actually nevermind, we might be able to use the `libguestfs-make-fixed-appliance` program from nixpkgs instead of debian. I'll investigate.
