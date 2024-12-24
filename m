From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: be extremely principled about cross builds
Date: Tue, 24 Dec 2024 10:03:30 +0000
Message-ID: <356769.rc1896616112@nixpkgs.nixlore.dev>
In-Reply-To: <356769.patch.f5a5ea457964@nixpkgs.nixlore.dev>
References: <356769@nixpkgs.nixlore.dev> <356769.patch.f5a5ea457964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356769#discussion_r1896616112
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -226,9 +225,34 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      }"
> +      "${setTarget}.llvm-libunwind=${
> +        if (!useLLVMTarget || stdenv.targetPlatform.isFreeBSD) then
> +          "no"
> +        else if withBundledLLVM then
> +          "in-tree"
> +        else
> +          "system"

This is repeated three times — maybe a function?
