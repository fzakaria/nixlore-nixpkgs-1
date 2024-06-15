From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.apron:_0.9.14_=E2=86=92_0.9.15?=
Date: Sat, 15 Jun 2024 23:19:23 +0000
Message-ID: <318075.rc1641577608@nixpkgs.nixlore.dev>
In-Reply-To: <318075.patch.eeb07de1e51c@nixpkgs.nixlore.dev>
References: <318075@nixpkgs.nixlore.dev> <318075.patch.eeb07de1e51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318075#discussion_r1641577608
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/apron/default.nix b/pkgs/development/ocaml-modules/apron/default.nix
> @@ -4,26 +4,23 @@
> [...]
> -  # TODO: Doesn't produce the library correctly if true
> -  strictDeps = false;
> -
>    outputs = [ "out" "dev" ];
>  
>    configurePhase = ''
>      runHook preConfigure
> -    ./configure -prefix $out ${lib.optionalString stdenv.isDarwin "-no-strip"}

this is still needed...


```
       > /nix/store/i6f0g5q8z8nnxiz1fi32kan4qzpgr4wv-cctools-binutils-darwin-16.0.6-973.0.1/bin/strip: error: option is not supported for MachO
```

the option is called `--no-strip` now
