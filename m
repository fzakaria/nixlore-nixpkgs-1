From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic: add orca (screen reader) support
Date: Thu, 19 Jun 2025 15:21:56 +0000
Message-ID: <417847.rc2157265167@nixpkgs.nixlore.dev>
In-Reply-To: <417847.patch.4b3f38fb7708@nixpkgs.nixlore.dev>
References: <417847@nixpkgs.nixlore.dev> <417847.patch.4b3f38fb7708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417847#discussion_r2157265167
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -13,6 +13,7 @@
>  
>  let
>    cfg = config.services.desktopManager.cosmic;
> +  notExcluded = pkg: (utils.disablePackageByName pkg config.environment.cosmic.excludePackages);

```suggestion
  notExcluded = pkg: utils.disablePackageByName pkg config.environment.cosmic.excludePackages;
```
