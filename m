From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: Expose the freeform results readonly via '_module.freeformConfig'
Date: Sat, 26 Apr 2025 18:53:12 +0000
Message-ID: <390952.rc2061544469@nixpkgs.nixlore.dev>
In-Reply-To: <390952.patch.08522184ca25@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev> <390952.patch.08522184ca25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952#discussion_r2061544469
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1185,6 +1214,12 @@ let
>        inherit contents;
>      };
>  
> +  /**
> +    Return a definition with file location information.

```suggestion
    Return a definition property that adds file location information.
    
    The file location information affects error messages and introspection data in `options`.
    By constructing `mkDefinition` properties, you can preserve this information when generically replicating definitions from one place to another.
    It overrides the default behavior of assigning the module location to all option definitions contained within it.
    
    # Inputs
    
    - `file`: ...
    
    - `value`: a definition. This may contain further properties such as `mkMerge`, etc.
    
    # Output
    
    A module system property that preserves the location of the definition.
```
