From: "dimitrijer" <dimitrijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.janestreet: 0.16 -> 0.17
Date: Thu, 25 Jul 2024 19:03:12 +0000
Message-ID: <329201.rc1691993208@nixpkgs.nixlore.dev>
In-Reply-To: <329201.rc1690014325@nixpkgs.nixlore.dev>
References: <329201@nixpkgs.nixlore.dev> <329201.rc1690014325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329201#discussion_r1691993208
X-GitHub-Login: dimitrijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -751,7 +751,9 @@ let
>  
>      # Jane Street
>      janePackage =
> -      if lib.versionOlder "4.13.1" ocaml.version
> +      if lib.versionOlder "5.0" ocaml.version

Will this work for `ocaml.version` that is exactly `5.1`?

```
nix-repl> nixpkgs.lib.versionOlder "5.1" "5.1"
false
```
