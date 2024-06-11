From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: fix cross compiling
Date: Tue, 11 Jun 2024 16:35:39 +0000
Message-ID: <318935.rc1635183502@nixpkgs.nixlore.dev>
In-Reply-To: <318935.patch.2c52c936f752@nixpkgs.nixlore.dev>
References: <318935@nixpkgs.nixlore.dev> <318935.patch.2c52c936f752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318935#discussion_r1635183502
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -129,6 +129,13 @@ in
>          boost182
>        ];
>  
> +      nativeBuildInputs = [

```suggestion
      nativeBuildInputs = common.nativeBuildInputs ++ [ llvmPackages.llvm ];
```

Maybe better just declaring what is need for cross compilation.
