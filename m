From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.FLAMES: fix build
Date: Fri, 12 Apr 2024 14:18:46 +0000
Message-ID: <303210.rc1562620219@nixpkgs.nixlore.dev>
In-Reply-To: <303210.patch.8628dda9b98f@nixpkgs.nixlore.dev>
References: <303210@nixpkgs.nixlore.dev> <303210.patch.8628dda9b98f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303210#discussion_r1562620219
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -657,7 +657,7 @@ let
>      rGEDI = with pkgs; [ libgeotiff.dev libaec zlib.dev hdf5.dev ];
>      rawrr = [ pkgs.mono ];
>      HDF5Array = [ pkgs.zlib.dev ];
> -    FLAMES = [ pkgs.zlib.dev ];
> +    FLAMES = with pkgs; [ zlib.dev bzip2.dev xz.dev ];

```suggestion
    FLAMES = [ pkgs.bzip2.dev pkgs.xz.dev pkgs.zlib.dev ];
```
Avoid `with` whenever you can. Can lead to issues in static analysis.
