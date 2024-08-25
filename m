From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesystems: fix values with spaces or tabs in their name
Date: Sun, 25 Aug 2024 13:48:45 +0000
Message-ID: <336817.rc1730357462@nixpkgs.nixlore.dev>
In-Reply-To: <336817.patch.8950469b9a9b@nixpkgs.nixlore.dev>
References: <336817@nixpkgs.nixlore.dev> <336817.patch.8950469b9a9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336817#discussion_r1730357462
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -186,7 +186,7 @@ let
>        isBindMount = fs: builtins.elem "bind" fs.options;
>        skipCheck = fs: fs.noCheck || fs.device == "none" || builtins.elem fs.fsType fsToSkipCheck || isBindMount fs;
>        # https://wiki.archlinux.org/index.php/fstab#Filepath_spaces
> -      escape = string: builtins.replaceStrings [ " " "\t" ] [ "\\040" "\\011" ] string;
> +      escape = string: builtins.replaceStrings [ " " "\t" ] [ "\\x20" "\\011" ] string;

Looks good but I'm wondering if we have the same issue with tabs.
