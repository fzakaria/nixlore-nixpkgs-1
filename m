From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: unstable-2023-10-23 -> unstable-2023-11-27; harec: unstable-2023-10-22 -> unstable-2023-11-29
Date: Mon, 04 Dec 2023 09:13:31 +0000
Message-ID: <271476.rc1413572350@nixpkgs.nixlore.dev>
In-Reply-To: <271476.patch.a47d6e0fd6ed@nixpkgs.nixlore.dev>
References: <271476@nixpkgs.nixlore.dev> <271476.patch.a47d6e0fd6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271476#discussion_r1413572350
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    else if stdenv.hostPlatform.isAarch64 then "aarch64"
> +    else if stdenv.hostPlatform.isRiscV64 then "riscv64"
> +    else builtins.throw "Unsupported architecture: ${stdenv.hostPlatform.system}";
> +  platform =
> +    if stdenv.hostPlatform.isLinux then "linux"
> +    else if stdenv.hostPlatform.isFreeBSD then "freebsd"
> +    else builtins.throw "Unsupported platform: ${stdenv.hostPlatform.system}";
> +in

```suggestion
  arch     = builtins.elemAt (lib.splitString "-" stdenv.hostPlatform.system) 0;
  platform = builtins.elemAt (lib.splitString "-" stdenv.hostPlatform.system) 1;
in    
  assert builtins.elem arch [ "aarch64" "riscv64" "x86_64" ];
  assert builtins.elem platform [ "freebsd" "linux" ];

```

or without splitString. 
```
arch = stdenv.hostPlatform.uname.processor;
platform = lib.toLower stdenv.hostPlatform.uname.system;
```
could also work, for linux at least.
