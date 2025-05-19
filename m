From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: prevent incorrect package definitions
Date: Mon, 19 May 2025 21:28:46 +0000
Message-ID: <394838.rc2096512395@nixpkgs.nixlore.dev>
In-Reply-To: <394838.rc2026614928@nixpkgs.nixlore.dev>
References: <394838@nixpkgs.nixlore.dev> <394838.rc2026614928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394838#discussion_r2096512395
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -33,6 +33,31 @@ in
>    ### Deprecated aliases - for backward compatibility
>  
>  mapAliases ({
> +  # Prevent incorrect Python packaging attempts.
> +  # Note: `{ python3, python3Packages, ... }: with python3Packages; [ ... python3 ]` still works, since `with` has lower priority.
> +  pythonPackages = throw "do not use pythonPackages when building Python packages, specify each used package as a separate argument"; # do not remove

This entry is not producing the desired error. Instead it's producing

```
error:
       … while evaluating a branch condition
         at /home/me/code/nixpkgs/pkgs/development/interpreters/python/passthrufun.nix:42:13:
           41|             name: value:
           42|             if lib.isDerivation value then
             |             ^
           43|               lib.extendDerivation (

       … while evaluating a branch condition
         at /home/me/code/nixpkgs/pkgs/top-level/python-aliases.nix:17:29:
           16|   # sets from building on Hydra.
           17|   removeDistribute = alias: if lib.isDerivation alias then lib.dontDistribute alias else alias;
             |                             ^
           18|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Alias pythonPackages is still in python-packages.nix
```

I think it's because `pythonPackages` in this scope is explicitly set to `self` here: https://github.com/NixOS/nixpkgs/blob/8d0274556b6d3b6f43dc1fc978d274765ba3bbc7/pkgs/development/interpreters/python/python-packages-base.nix#L151
