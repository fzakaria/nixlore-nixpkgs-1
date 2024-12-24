From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] podman-desktop: 1.13.2 -> 1.15.0
Date: Tue, 24 Dec 2024 08:33:42 +0000
Message-ID: <361460.rc1896540669@nixpkgs.nixlore.dev>
In-Reply-To: <361460.patch.1eaf324be190@nixpkgs.nixlore.dev>
References: <361460@nixpkgs.nixlore.dev> <361460.patch.1eaf324be190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361460#discussion_r1896540669
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman-desktop/default.nix b/pkgs/applications/virtualization/podman-desktop/default.nix
> @@ -3,30 +3,30 @@
> [...]
>    };
>  
> -  pnpmDeps = pnpm.fetchDeps {
> -    inherit (finalAttrs) pname version src;
> -    hash = "sha256-LPsNRd1c/cQeyBn3LZKnKeAsZ981sOkLYTnXIZL82LA=";
> +  pnpmDeps = pnpm_9.fetchDeps {
> +    inherit (finalAttrs) pname version src patches;
> +    hash = "sha256-EzkAcd84JEBq6eDkh9XCGfCyeo5r2vpZSIvb2hqpsBU=";

This hash always will be different in nixpkgs-review in x86_64-linux report.

In nixpkgs-review

```
error: hash mismatch in fixed-output derivation '/nix/store/hm84x737h5dnd3g2ky8k5hg6fkmd8ly6-podman-desktop-pnpm-deps.drv':
         specified: sha256-EzkAcd84JEBq6eDkh9XCGfCyeo5r2vpZSIvb2hqpsBU=
            got:    sha256-2wmMuymv8C1ZVeGnWf2R3t9cf1jqiFIw0KJ/m3/cxZs=
error: 1 dependencies of derivation '/nix/store/wgrqfbf8wqkhvk7br091vw2nkfpn94dg-podman-desktop-1.15.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fiw3n0zkxpwv2zcsc6zc0rya43rs315l-review-shell.drv' failed to build
```

It succeeds in darwin. I have no idea what is this :thinking:
