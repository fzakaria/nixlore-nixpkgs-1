From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Sun, 06 Apr 2025 17:02:28 +0000
Message-ID: <396595.rc2030206227@nixpkgs.nixlore.dev>
In-Reply-To: <396595.patch.a3c9221d642d@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev> <396595.patch.a3c9221d642d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#discussion_r2030206227
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -417,6 +434,11 @@ in
>            '';
>          }
>        ];
> +
> +    nixpkgs.config.allowUnfreePredicate = lib.mkIf (
> +      builtins.length config.nixpkgs.allowUnfreePackages > 0
> +    ) (pkg: builtins.elem (lib.getName pkg) config.nixpkgs.allowUnfreePackages);

To make this more scalable:

```suggestion
    ) (pkg: allowUnfreePackagesAsSet?${lib.getName pkg});
```

And then in a `let` binding outside of the `pkg:` function, something like

```nix
lib.genAttrs (_name: null) config.nixpkgs.allowUnfreePackages
```
