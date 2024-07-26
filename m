From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd: 14.0 -> 14.1
Date: Fri, 26 Jul 2024 18:30:28 +0000
Message-ID: <330069.rc1693453005@nixpkgs.nixlore.dev>
In-Reply-To: <330069.rc1693173119@nixpkgs.nixlore.dev>
References: <330069@nixpkgs.nixlore.dev> <330069.rc1693173119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330069#discussion_r1693453005
X-GitHub-Login: rhelmot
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

They can be separate, but mount (like fsck) is kind of useless without its helper programs. Do you think it's actually worth separating them? We also have the option of patching it to look up the helper programs by embedded absolute path instead of by $PATH, which would make them an explicit dependency instead of an implicit dependency (old option) or a bundled dependency (current option)
