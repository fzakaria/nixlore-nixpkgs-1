From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add CPU model support to target platform
Date: Sat, 25 May 2024 08:59:13 +0000
Message-ID: <313539.rc1614485730@nixpkgs.nixlore.dev>
In-Reply-To: <313539.patch.d0d1e74f7c92@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev> <313539.patch.d0d1e74f7c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539#discussion_r1614485730
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -82,6 +86,13 @@ let
>        isCompatible = _: throw "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";
>        # Derived meta-data
>        useLLVM = final.isFreeBSD;
> +      cpuModel = let
> +        name = if args ? cpuModel then args.cpuModel else "generic";

```suggestion
        name = args.cpuModel or "generic";
```
can be simplified with `or`
