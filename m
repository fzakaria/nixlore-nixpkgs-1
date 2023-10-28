From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-stage-1: Support for user shells
Date: Sat, 28 Oct 2023 16:48:28 +0000
Message-ID: <262583.rc1375281674@nixpkgs.nixlore.dev>
In-Reply-To: <262583.rc1375238759@nixpkgs.nixlore.dev>
References: <262583@nixpkgs.nixlore.dev> <262583.rc1375238759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262583#discussion_r1375281674
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -750,17 +758,20 @@ in {
> [...]
> +        "/etc/shells".text = lib.concatStringsSep "\n" (lib.unique (lib.mapAttrsToList (_: u: u.shell) config.boot.initrd.systemd.users)) + "\n";
>        };
>  
> +      storePaths = [ "${pkgs.shadow}/bin/nologin" ];
> +
>        users = {
> -        root = {};
> +        root = { shell = lib.mkDefault "/bin/bash"; };

Well, login is disabled via `/etc/shadow` by default. When `emergencyAccess` is set to something other than false, this needs to not be `nologin`
