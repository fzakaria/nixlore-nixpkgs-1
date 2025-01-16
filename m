From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: 4.8.2.3 -> 4.8.3.1
Date: Thu, 16 Jan 2025 08:17:02 +0000
Message-ID: <374131.rc1917929873@nixpkgs.nixlore.dev>
In-Reply-To: <374131.rc1917343868@nixpkgs.nixlore.dev>
References: <374131@nixpkgs.nixlore.dev> <374131.rc1917343868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374131#discussion_r1917929873
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
> @@ -20,8 +20,20 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "amnezia-vpn";
> +    repo = "amnezia-client";
> +    tag = version;
> +    hash = "sha256-U/fVO9GcSdxFg5r57vX5Ylgu6CMjG4GKyInIgBNUiEw=";
> +    fetchSubmodules = true;
> +  };

I tried to setup a `nix-update-script` with the `--subpackage` option, but it does not work until I put the sources in the `let...in` expression as in the example in `nix-update` [docs](https://github.com/Mic92/nix-update?tab=readme-ov-file#subpackages).

If I run
```bash
nix-update --subpackage amnezia-tun2socks --subpackage amnezia-xray amnezia-vpn
```
in previous implementation with `finalAttrs`, then I get error:
```
error:
       … while evaluating attribute 'cargo_deps'
         at «string»:41:3:
           40|   go_modules_old = pkg.go-modules.outputHash or null;
           41|   cargo_deps = pkg.cargoDeps.outputHash or null;
             |   ^
           42|   cargo_vendor_deps = pkg.cargoDeps.vendorStaging.outputHash or null;

error: attribute 'amnezia-tun2socks' missing
       at «string»:8:9:
            7|            (if args ? overlays then { overlays = [ ]; } else {});
            8|   pkg = (pkgs inputs)."amnezia-vpn"."amnezia-tun2socks";
             |         ^
            9|   sanitizePosition = x: x;
```
            
Any ideas?
