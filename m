From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesystems: fix values with spaces or tabs in their name
Date: Sun, 08 Sep 2024 12:07:57 +0000
Message-ID: <336817.rc1749208186@nixpkgs.nixlore.dev>
In-Reply-To: <336817.rc1746948413@nixpkgs.nixlore.dev>
References: <336817@nixpkgs.nixlore.dev> <336817.rc1746948413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336817#discussion_r1749208186
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -186,7 +186,7 @@ let
>        isBindMount = fs: builtins.elem "bind" fs.options;
>        skipCheck = fs: fs.noCheck || fs.device == "none" || builtins.elem fs.fsType fsToSkipCheck || isBindMount fs;
>        # https://wiki.archlinux.org/index.php/fstab#Filepath_spaces
> -      escape = string: builtins.replaceStrings [ " " "\t" ] [ "\\040" "\\011" ] string;
> +      escape = string: builtins.replaceStrings [ " " "\t" ] [ "\\x20" "\\x9" ] string;

Alright, sure, but how do you specifically use `utils.escapeSystemdPath` specifically on systemd units that are generated outside of the NixOS generation, completely away from Nix? You have a systemd component that takes whatever's in the fstab and uses it to generate mount units. You can't make Nix give it something else that's not in the fstab already
