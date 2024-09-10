From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide/nixos: remove `with lib;` part 5
Date: Tue, 10 Sep 2024 23:12:56 +0000
Message-ID: <335647.rc1752921661@nixpkgs.nixlore.dev>
In-Reply-To: <335647.r2294203612@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev> <335647.r2294203612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647#discussion_r1752921661
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/clone-config.nix b/nixos/modules/profiles/clone-config.nix
> @@ -10,29 +7,29 @@ let
> [...]
>    relocatedModuleFiles =
>      let
>        relocateNixOS = path:
> -        "<nixpkgs/nixos" + removePrefix nixosPath (toString path) + ">";
> +        "<nixpkgs/nixos" + lib.removePrefix nixosPath (toString path) + ">";
>      in
> -      { nixos = map relocateNixOS partitionedModuleFiles.nixos;
> +      { nixos = map relocateNixOS lib.partitionedModuleFiles.nixos;

revert
