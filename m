From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: ensure newline in --files-from
Date: Wed, 31 Jul 2024 19:20:27 +0000
Message-ID: <319807.rc1698995513@nixpkgs.nixlore.dev>
In-Reply-To: <319807.patch.e4a4da8794d0@nixpkgs.nixlore.dev>
References: <319807@nixpkgs.nixlore.dev> <319807.patch.e4a4da8794d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319807#discussion_r1698995513
X-GitHub-Login: emilylange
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

`lib.concatLines` does what we need out of the box:

https://github.com/NixOS/nixpkgs/blob/c68bae316281af1b80a1d12c6f56d2b92b6f2d3a/lib/strings.nix#L272-L298

```suggestion
                cat ${pkgs.writeText "staticPaths" (concatLines backup.paths)} >> ${filesFromTmpFile}
```
