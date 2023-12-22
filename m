From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Various eval fixes with `allowAliases = false`
Date: Fri, 22 Dec 2023 21:50:09 +0000
Message-ID: <276112.rc1435360380@nixpkgs.nixlore.dev>
In-Reply-To: <276112.rc1435352119@nixpkgs.nixlore.dev>
References: <276112@nixpkgs.nixlore.dev> <276112.rc1435352119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276112#discussion_r1435360380
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
> @@ -21,7 +21,7 @@ stdenvNoCC.mkDerivation {
>  
>    nativeBuildInputs = [ gtk3 ];
>  
> -  propagatedBuildInputs = [ breeze-icons gnome-icon-theme hicolor-icon-theme ];
> +  propagatedBuildInputs = [ plasma5Packages.breeze-icons gnome-icon-theme hicolor-icon-theme ];

Yeah this is necessary because on master, this fails:
```
$ nix-instantiate -A gruvbox-plus-icons --arg config '{ allowAliases = false; }'
error:
       … while calling the 'throw' builtin

         at /home/tweagysil/src/nixpkgs/pr/lib/customisation.nix:206:13:

          205|        then makeOverridable f allArgs
          206|        else throw "lib.customisation.callPackageWith: ${error}";
             |             ^
          207|

       error: lib.customisation.callPackageWith: Function called without required argument "breeze-icons" at /home/tweagysil/src/nixpkgs/pr/pkgs/by-name/gr/gruvbox-plus-icons/package.nix:6
```

This is because `breeze-icons` is an alias. We can look into `aliases.nix` to see where it comes from: https://github.com/NixOS/nixpkgs/blob/989df07dc54ec214b324a720b5bdf056c3132a3e/pkgs/top-level/aliases.nix#L1087-L1089

So the change here just inlines the alias, therefore not using the alias anymore
