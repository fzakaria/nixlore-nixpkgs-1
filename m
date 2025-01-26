From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sun, 26 Jan 2025 10:11:36 +0000
Message-ID: <370444.rc1929710931@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1929710931
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/on-machine-backend.nix b/nixos/modules/system/vars/on-machine-backend.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +      PATH=${lib.makeBinPath [ pkgs.coreutils ]}
> +
> +      # make the output directory overridable
> +      OUT_DIR=''${OUT_DIR:-${cfg.fileLocation}}
> +
> +      # check if all files are present or all files are missing
> +      # if not, they are in an incosistent state and we bail out

nit:

```suggestion
      # if not, they are in an inconsistent state and we bail out
```
