From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammar: ensure enough space when updating id of shared lib on Darwin
Date: Mon, 04 Dec 2023 05:32:16 +0000
Message-ID: <271974.rc1413389473@nixpkgs.nixlore.dev>
In-Reply-To: <271974.patch.c7908050488a@nixpkgs.nixlore.dev>
References: <271974@nixpkgs.nixlore.dev> <271974.patch.c7908050488a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271974#discussion_r1413389473
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar.nix b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
> @@ -26,6 +26,9 @@ stdenv.mkDerivation ({
>    CFLAGS = [ "-Isrc" "-O2" ];
>    CXXFLAGS = [ "-Isrc" "-O2" ];
>  
> +  # Ensure that there is enough space to update the install names of the output on Darwin.
> +  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-headerpad_max_install_names";
> +

nit: env variables should go into the env attribute set -- so including the two variables, CFLAGS and CXXFLAGS, should get something like:
```nix
  env = {
    CFLAGS = toString [ "-Isrc" "-O2" ];
    CXXFLAGS = toString [ "-Isrc" "-O2" ];
  } // lib.optionalAttrs stdenv.isDarwin {
    # Ensure that there is enough space to update the install names of the output on Darwin.
    NIX_LDFLAGS = "-headerpad_max_install_names";
  };
```

there is some justification for this in #217206 and i just double checked on the matrix `#dev:nixos.org` channel that this applies to all env vars.
