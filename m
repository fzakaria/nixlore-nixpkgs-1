From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper, bintools-wrapper: Improve hooks that run before invocation
Date: Mon, 23 Dec 2024 20:43:31 +0000
Message-ID: <366960.rc1896109318@nixpkgs.nixlore.dev>
In-Reply-To: <366960.rc1896087743@nixpkgs.nixlore.dev>
References: <366960@nixpkgs.nixlore.dev> <366960.rc1896087743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366960#discussion_r1896109318
X-GitHub-Login: reckenrode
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

This hook is nearly vestigial. Darwin only uses this hook early in the bootstrap. Once it builds a version of ld64 supporting code-sigining, it’s no longer used. It can be dropped once Darwin’s bootstrap tools are updated with that version of ld64, which should hopefully be doable after this staging-next merge. Getting clang 19 into the bootstrap is also important for other reasons (such as guaranteeing C23 support in the bootstrap).

Edit: Looks like staging-next was merged, so now just the bootstrap tools need updated.
