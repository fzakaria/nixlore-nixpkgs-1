From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bring all packaging layers into a single fixpoint
Date: Sat, 20 Sep 2025 17:34:09 +0000
Message-ID: <273815.c3315130118@nixpkgs.nixlore.dev>
In-Reply-To: <273815@nixpkgs.nixlore.dev>
References: <273815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273815#issuecomment-3315130118
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> { deps, ... }:
> {
>   deps = { pkgs, ... }: {
>     /* ... */
>     boost = pkgs.boost_180;
>   };
> ```


Ah, nice! One reading would be that this does introduce structured DI hints, but rather than wrapping the lamda into a hints-augmented structure (clumsily described in https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-3314341207), you embed the hints in the lambda using a fixpoint, and you use these "hints" to implement "aliases".

It seems that you choose the "absolute (attribute) paths" approach for the description of how to satisfy the dependencies: rather than asking for a scope-relative "boost_180", you count your implementation path from "pkgs". This probably has implications for relocatability of "recipes", but I am most curious as to how would you approach subscopes such as `python3XXPackages`, where you need to be able to request both `pkgs.{protobuf,cmake,meson}` and `pythonPackages.{protobuf,cmake,meson}`, in a way that works equally for `python3{,11,12,13}Packages`. Would you present them with different global fixpoints?..

I asked @DavHau whether he provisioned a solution to this issue in dream2nix, and my understanding is it was out-of-scope
