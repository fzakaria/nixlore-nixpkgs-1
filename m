From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-symbols: unstable-2023-11-17 -> 4.0.0-unstable-2024-05-17
Date: Fri, 17 May 2024 13:48:30 +0000
Message-ID: <312296.rc1605041902@nixpkgs.nixlore.dev>
In-Reply-To: <312296.patch.33589b279ef1@nixpkgs.nixlore.dev>
References: <312296@nixpkgs.nixlore.dev> <312296.patch.33589b279ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312296#discussion_r1605041902
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/material-symbols/default.nix b/pkgs/data/fonts/material-symbols/default.nix
> @@ -1,18 +1,19 @@
> [...]
> +  rename,
> +  unstableGitUpdater,
>  }:
> -
>  stdenvNoCC.mkDerivation {
>    pname = "material-symbols";
> -  version = "unstable-2023-11-17";
> +  version = "unstable-2024-05-16";

This unstable versioning schema does not match our conventions anymore.

https://github.com/NixOS/nixpkgs/blob/7b1905674befce4e188c8de391e3ecc4328eacd7/pkgs/README.md#package-naming

![image](https://github.com/NixOS/nixpkgs/assets/23431373/b0ad0245-e08f-4bdf-92f6-8f7dbae1a2ea)

Running the update script with `nix-shell maintainers/scripts/update.nix --argstr package material-symbols` should cause [another bump](https://github.com/google/material-design-icons/commit/ace1af08508a6562ef05055a606cf44ea583ce3b) and update the version to the correct format.
