From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.bind: Run named-checkconf on config file
Date: Thu, 13 Mar 2025 10:39:31 +0000
Message-ID: <389406.rc1993239626@nixpkgs.nixlore.dev>
In-Reply-To: <389406.patch.1020145d49af@nixpkgs.nixlore.dev>
References: <389406@nixpkgs.nixlore.dev> <389406.patch.1020145d49af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389406#discussion_r1993239626
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -49,8 +49,10 @@ let
>      };
>    };
>  
> -  confFile = pkgs.writeText "named.conf"
> -    ''
> +  confFile = pkgs.writeTextFile {
> +    name = "named.conf";
> +    checkPhase = ''${bindPkg}/bin/named-checkconf -z $target'';

```suggestion
    checkPhase = ''${lib.getExe' bindPkg "named-checkconf"} -z $target'';
```
