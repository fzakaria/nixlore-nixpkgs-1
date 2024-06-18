From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.44.1 -> 1.46.0 (fix build and outdated electron)
Date: Tue, 18 Jun 2024 15:29:36 +0000
Message-ID: <320554.rc1644662673@nixpkgs.nixlore.dev>
In-Reply-To: <320554.patch.9b3dddccc883@nixpkgs.nixlore.dev>
References: <320554@nixpkgs.nixlore.dev> <320554.patch.9b3dddccc883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320554#discussion_r1644662673
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
> @@ -31,17 +31,17 @@ let
> [...]
>      rev = "v${version}";
> -    hash = "sha256-/ZWpPpxnOCLGswrfbEPvfUn1LpdBQeR5LecRAB0PEhI=";
> +    hash = "sha256-BSbvgKiI89B+nxp5McBKTJAwgePt27C1QvSQLhTL7pQ=";
>    };
>  
>    patches = [
> -    ./no-static-lib.patch
> +    ./0001-no-stabic-lib.patch

No need to prefix the patch with `0001-` here.
```suggestion
    ./no-stabic-lib.patch
```

But more importantly, you forgot to delete the outdated patch at `./no-static-lib.patch`.
If you had kept the filename as is, this would likely not have happened.

https://github.com/Mic92/nixpkgs/blob/b839e92bea2d19bea84720ef360ff4a2b9919fc4/pkgs/development/libraries/libdeltachat/no-static-lib.patch
