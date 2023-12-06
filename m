From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkclipblock: init at 0.2.2
Date: Wed, 06 Dec 2023 21:50:09 +0000
Message-ID: <272092.rc1418016529@nixpkgs.nixlore.dev>
In-Reply-To: <272092.patch.0cdcc5febbfd@nixpkgs.nixlore.dev>
References: <272092@nixpkgs.nixlore.dev> <272092.patch.0cdcc5febbfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272092#discussion_r1418016529
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8974,6 +8974,8 @@ with pkgs;
>  
>    gtdialog = callPackage ../development/libraries/gtdialog { };
>  
> +  gtkclipblock = callPackage ../tools/misc/gtkclipblock { stdenv = gcc13Stdenv; };

I suggest to use the new by-name hierarchy.
```suggestion
  gtkclipblock = callPackage ../by-name/gt/gtkclipblock/package.nix { 
   stdenv = gcc13Stdenv; 
  };
```
