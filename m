From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Wed, 21 May 2025 21:19:44 +0000
Message-ID: <406740.rc2101188830@nixpkgs.nixlore.dev>
In-Reply-To: <406740.r2855697661@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.r2855697661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2101188830
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/db/json.nix b/pkgs/development/cuda-modules/db/json.nix
> @@ -0,0 +1,276 @@
> [...]
> +    (fmapPackages (
> +      otherAttrs: pname: systemNv: _: rawPackage: [
> +        {
> +          package.name.${pname} =
> +            if otherAttrs ? name then mkChooseLonger otherAttrs.name else lib.mkDefault pname;
> +        }
> +      ]
> +    ))

```suggestion
    fmapPackages (
      otherAttrs: pname: systemNv: _: rawPackage: [
        {
          package.name.${pname} =
            if otherAttrs ? name then mkChooseLonger otherAttrs.name else lib.mkDefault pname;
        }
      ]
    )
```
