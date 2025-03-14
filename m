From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Fri, 14 Mar 2025 16:21:09 +0000
Message-ID: <372979.rc1995870077@nixpkgs.nixlore.dev>
In-Reply-To: <372979.patch.c581c71cb8a1@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.patch.c581c71cb8a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1995870077
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -492,8 +497,7 @@ stdenv.mkDerivation (finalAttrs: {
>        (lib.mesonOption "umount-path" "${lib.getOutput "mount" util-linux}/bin/umount")
>  
>        # SSH
> -      # Disabled for now until someone makes this work.
> -      (lib.mesonOption "sshconfdir" "no")
> +      (lib.mesonOption "sshconfdir" "")
>        (lib.mesonOption "sshdconfdir" "no")

Future: `sshdconfdir` (note the `d`) is about https://github.com/systemd/systemd/blob/3a15daf4402ba2e35c27f21339e987d89f4f8a97/src/userdb/20-systemd-userdb.conf.in

> Make sure SSH authorized keys recorded in user records can be consumed by SSH
