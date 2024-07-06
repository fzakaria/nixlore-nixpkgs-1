From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripts/update: Set nix-update-script by default
Date: Sat, 06 Jul 2024 16:54:51 +0000
Message-ID: <325074.rc1667393272@nixpkgs.nixlore.dev>
In-Reply-To: <325074.patch.cd3fa01ae370@nixpkgs.nixlore.dev>
References: <325074@nixpkgs.nixlore.dev> <325074.patch.cd3fa01ae370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325074#discussion_r1667393272
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.nix b/maintainers/scripts/update.nix
> @@ -55,7 +55,7 @@ let
>  
>            somewhatUniqueRepresentant =
>              { package, attrPath }: {
> -              inherit (package) updateScript;
> +              updateScript = package.updateScript or (pkgs.nix-update-script { });

Falling back to a single value is pointless – it is meant to distinguish different packages.
