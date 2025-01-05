From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev: substitute /usr/bin/cat in rules
Date: Sun, 05 Jan 2025 09:44:57 +0000
Message-ID: <370740.rc1903234279@nixpkgs.nixlore.dev>
In-Reply-To: <370740.patch.b758495e5d02@nixpkgs.nixlore.dev>
References: <370740@nixpkgs.nixlore.dev> <370740.patch.b758495e5d02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370740#discussion_r1903234279
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -66,6 +66,7 @@ let
>            --replace \"/sbin/blkid \"${pkgs.util-linux}/sbin/blkid \
>            --replace \"/bin/mount \"${pkgs.util-linux}/bin/mount \
>            --replace /usr/bin/readlink ${pkgs.coreutils}/bin/readlink \
> +          --replace /usr/bin/cat ${pkgs.coreutils}/bin/cat \

AFAIK `--replace` is deprecated ( https://github.com/NixOS/nixpkgs/issues/356002 ), is it reasonable  that we switch to `--replace-quiet`? That should be the same behavior, but non deprecated. If I understand the code snippet correct we are traversing all kind of possible udev rules, so no one knows if all replacements are existing.
