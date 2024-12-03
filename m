From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide/nixos: remove `with lib;` part 5
Date: Tue, 03 Dec 2024 12:39:07 +0000
Message-ID: <335647.rc1867654126@nixpkgs.nixlore.dev>
In-Reply-To: <335647.r2294203612@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev> <335647.r2294203612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647#discussion_r1867654126
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/clone-config.nix b/nixos/modules/profiles/clone-config.nix
> @@ -10,29 +7,29 @@ let
> [...]
> -    filter (x: !isAttrs x && !lib.isFunction x) modules;
> +    lib.filter (x: !lib.isAttrs x && !lib.isFunction x) modules;
>  
>    # Partition module files because between NixOS and non-NixOS files.  NixOS
>    # files may change if the repository is updated.
> -  partitionedModuleFiles =
> -    let p = partition isNixOSFile moduleFiles; in
> +  lib.partitionedModuleFiles =

revert
