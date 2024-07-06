From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripts/update: Set nix-update-script by default
Date: Sat, 06 Jul 2024 16:48:46 +0000
Message-ID: <325074.rc1667392520@nixpkgs.nixlore.dev>
In-Reply-To: <325074.patch.cd3fa01ae370@nixpkgs.nixlore.dev>
References: <325074@nixpkgs.nixlore.dev> <325074.patch.cd3fa01ae370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325074#discussion_r1667392520
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.nix b/maintainers/scripts/update.nix
> @@ -120,7 +120,7 @@ let
>        if pathContent == null then
>          builtins.throw "Attribute path `${path}` does not exist."
>        else
> -        packagesWithPath prefix (path: pkg: builtins.hasAttr "updateScript" pkg)
> +        packagesWithPath prefix (path: pkg: !(builtins.hasAttr "updateScript" pkg && pkg.updateScript == null))

not blocking, but wonder why we didn't just use `pkg ? updateScript` instead of the `hasAttr` bit
