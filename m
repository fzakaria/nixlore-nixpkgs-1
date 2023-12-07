From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] advcpmv: new package
Date: Thu, 07 Dec 2023 05:12:46 +0000
Message-ID: <272535.rc1418364509@nixpkgs.nixlore.dev>
In-Reply-To: <272535.rc1418124125@nixpkgs.nixlore.dev>
References: <272535@nixpkgs.nixlore.dev> <272535.rc1418124125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272535#discussion_r1418364509
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7259,6 +7259,46 @@ with pkgs;
>  
>    cpcfs = callPackage ../tools/filesystems/cpcfs { };
>  
> +  advcpmv = let

Wouldn't it be possible to `callPackage` it like this?

```nix
{ lib
, coreutils
, ...
}:
let 
  coreutilsNoSingleBinary = coreutils.override { singleBinary = false; };
in
coreutilsNoSingleBinary.overrideAttrs (old: {
  ...
})
```

Even if it turns out not to be suited for the `callPackage` pattern, I still think there is merit to putting this in it's own file, if only for reasons like better organization, being able to view the git history of the file in isolation, and not having your editor deal with such a big file.
