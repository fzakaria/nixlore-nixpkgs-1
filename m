From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.guestfs: build and use from pkgs.libguestfs
Date: Tue, 04 Mar 2025 18:03:08 +0000
Message-ID: <385635.rc1979957032@nixpkgs.nixlore.dev>
In-Reply-To: <385635.rc1976331298@nixpkgs.nixlore.dev>
References: <385635@nixpkgs.nixlore.dev> <385635.rc1976331298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385635#discussion_r1979957032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5774,9 +5774,7 @@ self: super: with self; {
>  
>    guessit = callPackage ../development/python-modules/guessit { };
>  
> -  guestfs = callPackage ../development/python-modules/guestfs {
> -    qemu = pkgs.qemu;
> -  };
> +  guestfs = toPythonModule pkgs.libguestfs;

Very good catch!
