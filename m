From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: 18.0.0 -> 19.0.0
Date: Mon, 27 Jan 2025 13:06:50 +0000
Message-ID: <375175.rc1930499675@nixpkgs.nixlore.dev>
In-Reply-To: <375175.patch.2fa5a892d927@nixpkgs.nixlore.dev>
References: <375175@nixpkgs.nixlore.dev> <375175.patch.2fa5a892d927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375175#discussion_r1930499675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
> @@ -14,71 +15,116 @@
> [...]
> +    runHook preCheck
> +    ctest --exclude-regex '^(${lib.strings.concatStringsSep "|" finalAttrs.disabledTests})$'
> +    runHook postCheck
>    '';
>  
> +  postInstall =
> +    lib.optionalString pythonSupport ''
> +      mkdir -p $lib/${builtins.dirOf python3Packages.python.sitePackages}

```suggestion
      mkdir -p $lib/lib/${python3Packages.python.libPrefix}
```
