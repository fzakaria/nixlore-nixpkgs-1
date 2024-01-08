From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nftables: split python package from main
Date: Mon, 08 Jan 2024 19:31:17 +0000
Message-ID: <276123.rc1445235534@nixpkgs.nixlore.dev>
In-Reply-To: <276123.patch.e95a228693d2@nixpkgs.nixlore.dev>
References: <276123@nixpkgs.nixlore.dev> <276123.patch.e95a228693d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276123#discussion_r1445235534
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8254,10 +8254,7 @@ self: super: with self; {
>  
>    nfcpy = callPackage ../development/python-modules/nfcpy { };
>  
> -  nftables = toPythonModule (pkgs.nftables.override {
> -    python3 = python;
> -    withPython = true;
> -  });
> +  nftables = callPackage ../os-specific/linux/nftables/python.nix { nftables = pkgs.nftables; };

```suggestion
  nftables = callPackage ../os-specific/linux/nftables/python.nix {
    inherit (pkgs) nftables;
  };
```
seems to be the more common pattern in this file
