From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghdl-gcc: init at 4.1.0
Date: Mon, 08 Jul 2024 15:36:19 +0000
Message-ID: <322259.rc1668869854@nixpkgs.nixlore.dev>
In-Reply-To: <322259.patch.8dbbabec08ce@nixpkgs.nixlore.dev>
References: <322259@nixpkgs.nixlore.dev> <322259.patch.8dbbabec08ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322259#discussion_r1668869854
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghdl/test-simple.nix b/pkgs/by-name/gh/ghdl/test-simple.nix
> @@ -1,19 +1,22 @@
> -{ stdenv, ghdl-llvm, ghdl-mcode, backend }:
> +{ stdenv, lib, ghdl-llvm, ghdl-mcode, ghdl-gcc, backend }:
>  
>  let
> -  ghdl = if backend == "llvm" then ghdl-llvm else ghdl-mcode;
> +  ghdl = if backend == "llvm" then ghdl-llvm else (if backend == "gcc" then ghdl-gcc else ghdl-mcode);

Nix' syntax is designed such that this will do the expected thing even without parentheses:
```suggestion
  ghdl = if backend == "llvm" then ghdl-llvm else if backend == "gcc" then ghdl-gcc else ghdl-mcode;
```
