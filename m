From: "hellodword" <hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: ensure newline in --files-from
Date: Thu, 01 Aug 2024 02:08:07 +0000
Message-ID: <319807.rc1699295515@nixpkgs.nixlore.dev>
In-Reply-To: <319807.rc1698995513@nixpkgs.nixlore.dev>
References: <319807@nixpkgs.nixlore.dev> <319807.rc1698995513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319807#discussion_r1699295515
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -358,7 +358,7 @@ in
>                  ${resticCmd} cat config > /dev/null || ${resticCmd} init
>                ''}
>                ${optionalString (backup.paths != null && backup.paths != []) ''
> -                cat ${pkgs.writeText "staticPaths" (concatStringsSep "\n" backup.paths)} >> ${filesFromTmpFile}
> +                cat ${pkgs.writeText "staticPaths" ((concatStringsSep "\n" backup.paths) + "\n")} >> ${filesFromTmpFile}

Cool, thanks!
