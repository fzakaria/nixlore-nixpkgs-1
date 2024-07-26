From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd: 14.0 -> 14.1
Date: Fri, 26 Jul 2024 14:26:21 +0000
Message-ID: <330069.rc1693173119@nixpkgs.nixlore.dev>
In-Reply-To: <330069.patch.43fb06aa9299@nixpkgs.nixlore.dev>
References: <330069@nixpkgs.nixlore.dev> <330069.patch.43fb06aa9299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330069#discussion_r1693173119
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mount.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mount.nix
> @@ -1,13 +1,24 @@
> [...]
> +
> +  postBuild = lib.optionalString withMsdosfs ''
> +    make -C $BSDSRCDIR/sbin/mount_msdosfs $makeFlags
> +  '';
> +
> +  postInstall = lib.optionalString withMsdosfs ''
> +    make -C $BSDSRCDIR/sbin/mount_msdosfs $makeFlags install
> +  '';

Can these no be separate?
