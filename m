From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 05 Mar 2025 13:45:03 +0000
Message-ID: <367695.rc1981432559@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.22f36c62ba3c@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.22f36c62ba3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1981432559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/composable_kernel/default.nix b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
> @@ -1,112 +1,238 @@
> [...]
> +          --replace-fail '.NOTPARALLEL:' ""
> +      '';
> +      # grep -v mha Makefile
> +      # exit 1
> +      # Compile parallelism adjusted based on available RAM
> +      # Never uses less than cores/4, never uses more than cores
> +      preConfigure = ''
> +        ${old.preConfigure or ""}

```suggestion
      preConfigure = old.preConfigure or "" + ''
```
