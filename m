From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chiaki4deck: 1.7.4 -> 1.8.1; rename to chiaki-ng
Date: Thu, 22 Aug 2024 09:25:36 +0000
Message-ID: <332342.rc1726691944@nixpkgs.nixlore.dev>
In-Reply-To: <332342.patch.7b1f1f77ebaf@nixpkgs.nixlore.dev>
References: <332342@nixpkgs.nixlore.dev> <332342.patch.7b1f1f77ebaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332342#discussion_r1726691944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35928,7 +35928,15 @@ with pkgs;
>  
>    chiaki = libsForQt5.callPackage ../games/chiaki { };
>  
> -  chiaki4deck = qt6Packages.callPackage ../games/chiaki4deck { };
> +  chiaki-ng = kdePackages.callPackage ../games/chiaki-ng {
> +    libplacebo = libplacebo.overrideAttrs (old: {
> +      src = old.src.override {
> +        # broken with latest -- pinning to rev used by upstream per https://github.com/streetpea/chiaki-ng/blob/96d535db41bb9c3b37fbffcf2402d51e891ff960/scripts/build-libplacebo.sh#L9

```suggestion
        # broken with 7.349.0, pinning to rev used by upstream https://github.com/streetpea/chiaki-ng/blob/96d535db41bb9c3b37fbffcf2402d51e891ff960/scripts/build-libplacebo.sh#L9
        # see https://github.com/streetpea/chiaki-ng/issues/382
```
