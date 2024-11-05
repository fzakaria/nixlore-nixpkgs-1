From: "boldikoller" <boldikoller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Tue, 05 Nov 2024 10:38:55 +0000
Message-ID: <344225.rc1829122953@nixpkgs.nixlore.dev>
In-Reply-To: <344225.rc1824371039@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.rc1824371039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1829122953
X-GitHub-Login: boldikoller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
> @@ -0,0 +1,60 @@
> +{
> +  lib,
> +  makeDesktopItem,
> +  makeWrapper,
> +  stdenv,
> +  temurin-jre-bin-17,

That does not solve the problem. `fetchTarball` is not a package from nixpkgs but a built-in function. Adding `fetchTarball` just makes Nix build error out with the following:

```log
error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "fetchTarball" at /path/to/nixpkgs/pkgs/by-name/db/dbvisualizer/package.nix:7'
```

This makes perfect sense, since it is not the name of a package.
