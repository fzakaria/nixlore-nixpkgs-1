From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sat, 01 Feb 2025 06:35:27 +0000
Message-ID: <370444.rc1938212311@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc1929714155@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc1929714155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1938212311
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/options.nix b/nixos/modules/system/vars/options.nix
> @@ -0,0 +1,184 @@
> [...]
> +                      default = generator.config.name;
> +                      defaultText = "Name of the generator";
> +                    };
> +                    deploy = lib.mkOption {
> +                      description = ''
> +                        Whether the file should be deployed to the target machine.
> +
> +                        Enable this if the generated file is only used as an input to other generators.

should be disable. We cannot deduce this automatically since a file can be referenced  in another generator and still be needed to be deployed. We also cannot depend on single files by other generators, because files are stored as a unit. For the on-machine backend this option doesn't really make sense though, since we have no other storage location than where the files should be anyway.
