From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Wed, 21 May 2025 21:17:32 +0000
Message-ID: <406740.rc2101186032@nixpkgs.nixlore.dev>
In-Reply-To: <406740.r2855697661@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.r2855697661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2101186032
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/db/json.nix b/pkgs/development/cuda-modules/db/json.nix
> @@ -0,0 +1,276 @@
> [...]
> +        result =
> +          if hasTags then
> +            fmapAttrsToList actualSystems (
> +              systemNv: perTag:
> +              lib.addErrorContext "While unpacking `${pname}.${systemNv}` as `perTag`" (
> +                fmapAttrsToList perTag (
> +                  tag: rawPackage:
> +                  lib.addErrorContext "While parsing systemNv=${systemNv} tag=${tag} from path=${path}" (

```suggestion
                  lib.addErrorContext "while parsing systemNv=${systemNv} tag=${tag} from path=${path}" (
```
