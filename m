From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/repart-image: refactor to use mkDerivation instead of runCommand
Date: Thu, 21 Mar 2024 10:24:40 +0000
Message-ID: <297224.rc1533601929@nixpkgs.nixlore.dev>
In-Reply-To: <297224.patch.d9264d056893@nixpkgs.nixlore.dev>
References: <297224@nixpkgs.nixlore.dev> <297224.patch.d9264d056893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297224#discussion_r1533601929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
> @@ -247,36 +268,25 @@ in
> [...]
>  
>          mkfsEnv = mkfsOptionsToEnv cfg.mkfsOptions;
>        in
>        pkgs.callPackage ./repart-image.nix {
>          systemd = cfg.package;
> -        inherit (cfg) imageFileBasename compression split seed sectorSize;
> -        inherit fileSystems definitionsDirectory partitions mkfsEnv;
> +        inherit (cfg) name version imageFileBasename compression split seed sectorSize;

```suggestion
        inherit (cfg) pname version imageFileBasename compression split seed sectorSize;
```
