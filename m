From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper, bintools-wrapper: Improve hooks that run before invocation
Date: Mon, 23 Dec 2024 20:06:46 +0000
Message-ID: <366960.rc1896087743@nixpkgs.nixlore.dev>
In-Reply-To: <366960.patch.3fc1a00773dc@nixpkgs.nixlore.dev>
References: <366960@nixpkgs.nixlore.dev> <366960.patch.3fc1a00773dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366960#discussion_r1896087743
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1411,6 +1411,7 @@ these in the [Hooks Reference](#chap-hooks).
>  ### Compiler and Linker wrapper hooks {#compiler-linker-wrapper-hooks}
>  
>  If the file `${cc}/nix-support/cc-wrapper-hook` exists, it will be run at the end of the [compiler wrapper](#cc-wrapper).
> +If the file `${binutils}/nix-support/ld-wrapper-hook` exists, it will be run at the end of the linker wrapper, before the linker runs.
>  If the file `${binutils}/nix-support/post-link-hook` exists, it will be run at the end of the linker wrapper.

Within nixpkgs, this appears to be used by `pkgs/os-specific/darwin/signing-utils/post-link-sign-hook.nix` only.

https://github.com/NixOS/nixpkgs/blob/4168283a5b23ead5fe0e823195a42e66f1f25392/pkgs/os-specific/darwin/signing-utils/post-link-sign-hook.nix#L1-L17
