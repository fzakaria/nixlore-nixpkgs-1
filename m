From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Tue, 25 Mar 2025 11:26:40 +0000
Message-ID: <370444.rc2011890777@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r2011890777
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/on-machine-backend.nix b/nixos/modules/system/vars/on-machine-backend.nix
> @@ -0,0 +1,140 @@
> [...]
> +            all_files_missing=false
> +          else
> +            all_files_present=false
> +          fi
> +        '') (lib.attrValues gen.files)}
> +
> +        if [ $all_files_missing = false ] && [ $all_files_present = false ] ; then
> +          echo "Inconsistent state for generator: {gen.name}"

```suggestion
          echo "Inconsistent state for generator: ${gen.name}"
```
(unless this some ultra-obscure bash syntax i am not aware of ;)
