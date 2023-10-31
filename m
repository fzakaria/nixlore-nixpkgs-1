From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland-proxy-virtwl: unstable-2023-08-13 -> unstable-2023-10-27
Date: Tue, 31 Oct 2023 07:52:06 +0000
Message-ID: <264161.rc1377177459@nixpkgs.nixlore.dev>
In-Reply-To: <264161.rc1377075964@nixpkgs.nixlore.dev>
References: <264161@nixpkgs.nixlore.dev> <264161.rc1377075964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264161#discussion_r1377177459
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4796,7 +4796,9 @@ with pkgs;
>  
>    wayland-utils = callPackage ../tools/wayland/wayland-utils { };
>  
> -  wayland-proxy-virtwl = callPackage ../tools/wayland/wayland-proxy-virtwl { };
> +  wayland-proxy-virtwl = callPackage ../tools/wayland/wayland-proxy-virtwl {
> +    ocamlPackages = ocaml-ng.ocamlPackages_5_0;

Because it doesn't work:

```
       error: ocaml-migrate-parsetree is not available for OCaml 5.1.0
```
