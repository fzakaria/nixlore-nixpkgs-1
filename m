From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpsl: make python both a build and runtime dependency
Date: Thu, 20 Jun 2024 07:24:45 +0000
Message-ID: <321150.rc1647091287@nixpkgs.nixlore.dev>
In-Reply-To: <321150.patch.feabbe8bc4e0@nixpkgs.nixlore.dev>
References: <321150@nixpkgs.nixlore.dev> <321150.patch.feabbe8bc4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321150#discussion_r1647091287
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpsl/default.nix b/pkgs/development/libraries/libpsl/default.nix
> @@ -61,6 +62,7 @@ stdenv.mkDerivation rec {
>      "--with-psl-distfile=${publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
>      "--with-psl-file=${publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
>      "--with-psl-testfile=${publicsuffix-list}/share/publicsuffix/test_psl.txt"
> +    "PYTHON=${lib.getBin buildPackages.python3}/bin/python3"

```suggestion
    "PYTHON=${lib.getExe buildPackages.python3}"
```
