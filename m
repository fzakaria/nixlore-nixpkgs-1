From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Wed, 21 May 2025 20:19:07 +0000
Message-ID: <406740.rc2101093080@nixpkgs.nixlore.dev>
In-Reply-To: <406740.r2855697661@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.r2855697661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2101093080
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/db/json.nix b/pkgs/development/cuda-modules/db/json.nix
> @@ -0,0 +1,276 @@
> [...]
> +    name: p:
> +    !(builtins.elem name known.toplevel)
> +    && builtins.isAttrs p
> +    && builtins.any looksLikeSystem (builtins.attrNames p);
> +  looksLikeSystem = lib.flip builtins.elem known.systemsNv;
> +  licenseOf =
> +    pname: perSystem:
> +    lib.addErrorContext "While inferring the license of ${pname}" (

```suggestion
    lib.addErrorContext "while inferring the license of ${pname}" (
```
