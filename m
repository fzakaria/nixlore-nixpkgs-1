From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.nbd: init at 1.20.2
Date: Wed, 02 Oct 2024 12:06:50 +0000
Message-ID: <345908.rc1784375834@nixpkgs.nixlore.dev>
In-Reply-To: <345908.patch.917a11887a4d@nixpkgs.nixlore.dev>
References: <345908@nixpkgs.nixlore.dev> <345908.patch.917a11887a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345908#discussion_r1784375834
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -976,6 +976,10 @@ let
>  
>      libc = callPackage ../development/ocaml-modules/libc { };
>  
> +    libnbd = pkgs.libnbd.override {
> +      buildOcamlBindings = true;

```suggestion
    nbd = pkgs.libnbd.override {
      ocamlPackages = self;
      buildOcamlBindings = true;
```
