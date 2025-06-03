From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 20:03:44 +0000
Message-ID: <406740.rc2124823209@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124823209
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/json.nix b/pkgs/development/cuda-modules/_cuda/db/json.nix
> @@ -0,0 +1,294 @@
> [...]
> +              ${pname} = otherAttrs.version;
> +            };
> +            package.version.${pname}.${otherAttrs.version}.${rawPackage.sha256} = 1;
> +            archive.sha256.${rawPackage.sha256} =
> +              {
> +                inherit systemNv;
> +                url =
> +                  if lib.match "/redist/" rawPackage.relative_path != null then

```suggestion
                  if lib.hasInfix "/redist/" rawPackage.relative_path then
```
