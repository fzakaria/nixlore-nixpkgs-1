From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:39:15 +0000
Message-ID: <406740.rc2125123876@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124786169@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124786169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125123876
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/json.nix b/pkgs/development/cuda-modules/_cuda/db/json.nix
> @@ -0,0 +1,294 @@
> [...]
> +    !(builtins.elem name known.toplevel)
> +    && builtins.isAttrs p
> +    && builtins.any looksLikeSystem (builtins.attrNames p);
> +  looksLikeSystem = lib.flip builtins.elem known.systemsNv;
> +  licenseOf =
> +    pname: perSystem:
> +    lib.addErrorContext "while inferring the license of ${pname}" (
> +      if perSystem.license or null != null then

Ah, this one's even more confusing.

1. In case of upstream manifests `perSystem.license` always exists because this is the result of the nested `evalModules` with `license` defined as `default = null`
2. However, for `feature_*.json` it might be missing because hackety-hack I gave up and used different `options` for them
