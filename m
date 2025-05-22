From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems.elaborate.canExecute: handle different gcc.arch
Date: Thu, 22 May 2025 10:20:08 +0000
Message-ID: <403549.rc2102202418@nixpkgs.nixlore.dev>
In-Reply-To: <403549.patch.330fdc9943c5@nixpkgs.nixlore.dev>
References: <403549@nixpkgs.nixlore.dev> <403549.patch.330fdc9943c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403549#discussion_r2102202418
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
> @@ -494,6 +494,70 @@ rec {
> [...]
> +    => true
> +    isInferior "x86-64-v3" "x86-64"
> +    => false
> +    isInferior "x86-64" "x86-64"
> +    => false
> +    ```
> +  */
> +  isInferior = arch1: arch2: inferiors ? ${arch2} && lib.elem arch1 inferiors.${arch2};

In `builtins` and `lib`, functions starting with `is` usually take one argument and check if the argument has a certain property (e.g. `isBool`, `isFunction`, `isValidPosixName`). I think here, `hasInferior` would be a better naming and would align with existing functions like `hasAttr` or `hasPrefix` that receive two arguments.
