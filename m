From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-mode: update sourceRoot location
Date: Wed, 22 Nov 2023 22:50:49 +0000
Message-ID: <268671.rc1402778380@nixpkgs.nixlore.dev>
In-Reply-To: <268671.patch.f4f2c01d4bea@nixpkgs.nixlore.dev>
References: <268671@nixpkgs.nixlore.dev> <268671.patch.f4f2c01d4bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268671#discussion_r1402778380
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/default.nix
> @@ -4,11 +4,9 @@
> [...]
>    pname = "llvm-mode";
> -  inherit (llvmPackages.llvm) src version;
> +  inherit (llvmPackages.llvm) version;
>  
> -  postUnpack = ''
> -    sourceRoot="$sourceRoot/utils/emacs"
> -  '';
> +  src = llvmPackages.llvm.src + "/llvm/utils/emacs";

maybe 
```suggestion
  sourceRoot = llvmPackages.llvm.src + "/llvm/utils/emacs";
```
