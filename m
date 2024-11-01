From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Enable CURL so llvm-symbolizer supports debuginfod lookups
Date: Fri, 01 Nov 2024 11:26:49 +0000
Message-ID: <336550.rc1825718627@nixpkgs.nixlore.dev>
In-Reply-To: <336550.rc1731907420@nixpkgs.nixlore.dev>
References: <336550@nixpkgs.nixlore.dev> <336550.rc1731907420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336550#discussion_r1825718627
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -399,6 +402,8 @@ stdenv.mkDerivation (rec {
>          nativeInstallFlags
>        ])
>      )
> +  ] ++ optionals enableDebuginfod [
> +    "-DLLVM_ENABLE_CURL=ON"

My 2¢: I think it's better how roblabla originally wrote it. For one thing, you get back exactly the original derivation by passing an override of `enableDebuginfod = false;`, whereas if you pass `LLVM_ENABLE_CURL=OFF`, it's an unnecessary rebuild. Not to mention it's consistent with the code as currently written, and there is no indirection involved (so no other non-local code to read if you need to be certain about what is happening).
