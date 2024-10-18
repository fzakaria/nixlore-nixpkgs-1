From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.protobuf: propagate pkgs.protobuf
Date: Fri, 18 Oct 2024 02:08:41 +0000
Message-ID: <349270.rc1805721635@nixpkgs.nixlore.dev>
In-Reply-To: <349270.patch.c3777a81ecaa@nixpkgs.nixlore.dev>
References: <349270@nixpkgs.nixlore.dev> <349270.patch.c3777a81ecaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349270#discussion_r1805721635
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10725,7 +10725,9 @@ self: super: with self; {
>    };
>  
>    # Protobuf 5.x
> -  protobuf5 = callPackage ../development/python-modules/protobuf/default.nix { };
> +  protobuf5 = callPackage ../development/python-modules/protobuf/default.nix {
> +    inherit (pkgs) protobuf;

```suggestion
    inherit (pkgs.__splicedPackages) protobuf;
```
