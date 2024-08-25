From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Enable CURL so llvm-symbolizer supports debuginfod lookups
Date: Sun, 25 Aug 2024 03:11:38 +0000
Message-ID: <336550.rc1730201393@nixpkgs.nixlore.dev>
In-Reply-To: <336550.patch.58966d88d8c0@nixpkgs.nixlore.dev>
References: <336550@nixpkgs.nixlore.dev> <336550.patch.58966d88d8c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336550#discussion_r1730201393
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -120,7 +121,8 @@ stdenv.mkDerivation (rec {
>    ];
>  
>    buildInputs = [ libxml2 libffi ]
> -    ++ optional enablePFM libpfm; # exegesis
> +    ++ optional enablePFM libpfm # exegesis
> +    ++ optional (lib.versionAtLeast version "14") curl;

```suggestion
    ++ optional (!stdenv.isDarwin && lib.versionAtLeast version "14") curl;
```
