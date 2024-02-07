From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Wed, 07 Feb 2024 21:08:36 +0000
Message-ID: <286176.rc1482099263@nixpkgs.nixlore.dev>
In-Reply-To: <286176.rc1477288350@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.rc1477288350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1482099263
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -0,0 +1,151 @@
> [...]
> +      workdir = prefix + fs.overlay.workdir;
> +    in
> +    lib.mkIf (fs.overlay.upperdir != null)
> +      {
> +        "${rwName}" = {
> +          # Wait for sysroot to be mounted before creating upperdir and
> +          # workdir.
> +          after = [ "sysroot.mount" ];

What matters is with RequiresMountsFor=, systemd will do the right thing. If the user, however, include mounts in their overlay options that do not exist in the initrd, there is nothing we can do.
