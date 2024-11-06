From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn: use Go 1.22 to build
Date: Wed, 06 Nov 2024 08:07:42 +0000
Message-ID: <353931.rc1830550907@nixpkgs.nixlore.dev>
In-Reply-To: <353931.patch.7c5a50e11a92@nixpkgs.nixlore.dev>
References: <353931@nixpkgs.nixlore.dev> <353931.patch.7c5a50e11a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353931#discussion_r1830550907
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1786,7 +1786,7 @@ with pkgs;
>  
>    hyperpotamus = callPackage ../tools/misc/hyperpotamus { };
>  
> -  inherit (callPackages ../tools/networking/ivpn/default.nix {}) ivpn ivpn-service;
> +  inherit (callPackages ../tools/networking/ivpn/default.nix {buildGoModule = buildGo122Module;}) ivpn ivpn-service;

```suggestion
  inherit (callPackages ../tools/networking/ivpn/default.nix { buildGoModule = buildGo122Module; }) ivpn ivpn-service;
```

sorry tiny nit pick
