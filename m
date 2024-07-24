From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.libX11: fix compiling with llvm
Date: Wed, 24 Jul 2024 06:16:26 +0000
Message-ID: <329584.rc1689196116@nixpkgs.nixlore.dev>
In-Reply-To: <329584.patch.3c6127cf0129@nixpkgs.nixlore.dev>
References: <329584@nixpkgs.nixlore.dev> <329584.patch.3c6127cf0129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329584#discussion_r1689196116
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
> @@ -6,6 +6,6 @@ for p in "${params[@]}"; do
>      esac
>  done
>  
> -if $needsTarget; then
> +if $needsTarget && ! [[ "${0/*cpp/cpp}" == "cpp" ]]; then

```suggestion
if $needsTarget && [[ $0 != *cpp ]]; then
```

can just use the pattern matching available with `[[ ... ]]`
