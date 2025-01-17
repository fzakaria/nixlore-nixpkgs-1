From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Fri, 17 Jan 2025 14:21:31 +0000
Message-ID: <370444.rc1920264851@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc1912456675@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc1912456675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1920264851
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/options.nix b/nixos/modules/system/vars/options.nix
> @@ -0,0 +1,195 @@
> [...]
> +                      description = "The group name or id that will own the file.";
> +                      default = "root";
> +                    };
> +                    mode = lib.mkOption {
> +                      type = lib.types.strMatching "^[0-7]{3}$";
> +                      description = "The unix file mode of the file. Must be a 3-digit octal number.";
> +                      default = "400";
> +                    };

ideally we want to fix that in the preStart or with tmpfiles.d but there could be certain cases where it would be necessary to do it beforehand. But maybe it would be better to have a separate activation-script/service for that, that takes a file somewhere on the filesystem and links/copies it to the target? but tmpfiles also does that already, so not sure
