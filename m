From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvme: 1.7.1 -> 1.9; nvme-cli: 2.7.1 -> 2.9.1
Date: Sun, 02 Jun 2024 17:37:45 +0000
Message-ID: <309932.rc1623604395@nixpkgs.nixlore.dev>
In-Reply-To: <309932.patch.abd1525cd80f@nixpkgs.nixlore.dev>
References: <309932@nixpkgs.nixlore.dev> <309932.patch.abd1525cd80f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309932#discussion_r1623604395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libnvme/default.nix b/pkgs/os-specific/linux/libnvme/default.nix
> @@ -17,19 +18,20 @@
> [...]
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-hCR/K8bPXj8HthayrnwwGfI+wxpUwcWkcx3S/8h+3m8=";
> +    hash = "sha256-nXzYbj4BDxFii30yR+aTgqjQfyYMFiAIcV/OHI2y5Ws=";
>    };
>  
>    postPatch = ''
>      patchShebangs scripts
> +    substituteInPlace test/sysfs/sysfs-tree-diff.sh --replace /bin/bash ${bash}/bin/bash

```suggestion
    substituteInPlace test/sysfs/sysfs-tree-diff.sh \
      --replace-fail /bin/bash ${bash}/bin/bash
```
