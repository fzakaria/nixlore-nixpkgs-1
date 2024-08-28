From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix lints `Arg to lib.optional is a list` `*Flags not a list`
Date: Wed, 28 Aug 2024 16:00:15 +0000
Message-ID: <337743.rc1734944343@nixpkgs.nixlore.dev>
In-Reply-To: <337743.patch.b71f7f54a636@nixpkgs.nixlore.dev>
References: <337743@nixpkgs.nixlore.dev> <337743.patch.b71f7f54a636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337743#discussion_r1734944343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xr-hardware/package.nix b/pkgs/by-name/xr/xr-hardware/package.nix
> @@ -19,7 +19,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    dontBuild = true;
>  
>    installTargets = "install_package";
> -  installFlagsArray = "DESTDIR=${placeholder "out"}";
> +  installFlagsArray = [ "DESTDIR=${placeholder "out"}" ];

```suggestion
  installFlags = [ "DESTDIR=${placeholder "out"}" ];
```
