From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-mode: update sourceRoot location
Date: Wed, 22 Nov 2023 23:12:05 +0000
Message-ID: <268671.c1823614419@nixpkgs.nixlore.dev>
In-Reply-To: <268671@nixpkgs.nixlore.dev>
References: <268671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268671#issuecomment-1823614419
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Anderson Torres ***@***.***> writes:

> @AndersonTorres commented on this pull request.
>
> -------------------------------------------------------------------------------------------------------------------------
>
> In 
> pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/default.nix:
>
>>  
> -  postUnpack = ''
> -    sourceRoot="$sourceRoot/utils/emacs"
> -  '';
> +  src = llvmPackages.llvm.src + "/llvm/utils/emacs";
>
> maybe
>
> ⬇️ Suggested change 
> -  src = llvmPackages.llvm.src + "/llvm/utils/emacs";
> +  sourceRoot = llvmPackages.llvm.src + "/llvm/utils/emacs";
>

This is basically what I did when I first opened the PR. Could you 
explain why your way is preferred?
