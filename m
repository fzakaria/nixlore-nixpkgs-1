From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Fri, 17 Jan 2025 13:08:45 +0000
Message-ID: <370444.rc1920166867@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc1912456675@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc1912456675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1920166867
X-GitHub-Login: oddlama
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

If you remove these, everything will be owned by root I presume? That might make it hard to provision secrets for services which don't use `LoadCredential`
