From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonRelaxBuildDepsHook: init
Date: Sat, 15 Feb 2025 16:21:57 +0000
Message-ID: <382125.rc1957150294@nixpkgs.nixlore.dev>
In-Reply-To: <382125.patch.e90a930b8c03@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev> <382125.patch.e90a930b8c03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125#discussion_r1957150294
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -230,6 +230,29 @@ in
>      } ./python-recompile-bytecode-hook.sh
>    ) { };
>  
> +  pythonRelaxBuildDepsHook = callPackage (
> +    {
> +      makePythonHook,

```suggestion
      makePythonHook,
      writeTextFile,
```

BTW, hope that the use of `packaging` and `tomlkit` won't cause circular dependency in the future.
