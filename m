From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.libX11: fix compiling with llvm
Date: Thu, 25 Jul 2024 22:51:35 +0000
Message-ID: <329584.rc1692239544@nixpkgs.nixlore.dev>
In-Reply-To: <329584.rc1692232536@nixpkgs.nixlore.dev>
References: <329584@nixpkgs.nixlore.dev> <329584.rc1692232536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329584#discussion_r1692239544
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
> @@ -6,6 +6,6 @@ for p in "${params[@]}"; do
>      esac
>  done
>  
> -if $needsTarget; then
> +if $needsTarget && [[ $0 != *cpp ]]; then

The way it's opaque to me: 

1. What is `$0` in this context? Is this `add-clang-cc-cflags-before.sh`, run as a script, or something else?
2. Why is this contingent on matching exactly one thing with a `cpp` suffix? What's in the build directory such that this is an OK thing to do?
3. Why do these flags need to be skipped in this case?

As an implementation detail, I'm fine with this terse line. Without explanation, though, I find it completely inscrutable. I'd expect a huge comment in front of it explaining what's going on. 🙂
