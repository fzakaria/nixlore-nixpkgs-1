From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Mon, 04 Mar 2024 22:14:10 +0000
Message-ID: <278108.rc1511866997@nixpkgs.nixlore.dev>
In-Reply-To: <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev> <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#discussion_r1511866997
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunacy/package.nix b/pkgs/by-name/lu/lunacy/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +  # adds to the RPATHS of all shared objects (exe and libs)
> +  appendRunpaths = map (pkg: (lib.getLib pkg) + "/lib") [
> +    icu
> +    openssl
> +    stdenv.cc.libc
> +    stdenv.cc.cc
> +  ];

```suggestion
  ] ++ [
    # technically, this should be in runtimeDependencies but will not work as
    # "lib" is appended to all elements in the array
    "${placeholder "out"}/lib/lunacy"
  ];
```
