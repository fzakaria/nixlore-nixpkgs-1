From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix cross compilation
Date: Sun, 03 Dec 2023 19:19:53 +0000
Message-ID: <270592.rc1413187180@nixpkgs.nixlore.dev>
In-Reply-To: <270592.patch.aa3928fad42d@nixpkgs.nixlore.dev>
References: <270592@nixpkgs.nixlore.dev> <270592.patch.aa3928fad42d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270592#discussion_r1413187180
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -223,7 +223,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    disallowedReferences =
> -    lib.optionals (buildPackages.python3Packages.python != python)
> +    lib.optionals (buildPackages.python3Packages.python != python3Packages.python)
>        [ buildPackages.python3Packages.python ];

Rather than reverting this change, it might make sense to extend it to verify that we don't end up with two copies of Python (regular and libxcrypt-legacy) in the closure:
```suggestion
    lib.optional (buildPackages.python3Packages.python != python3Packages.python)
      buildPackages.python3Packages.python ++
    lib.optional (python3Packages.python != python) python3Packages.python;
```
```
