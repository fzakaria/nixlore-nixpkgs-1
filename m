From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Fri, 24 Jan 2025 09:03:45 +0000
Message-ID: <354755.rc1928356695@nixpkgs.nixlore.dev>
In-Reply-To: <354755.patch.09519744f1ba@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev> <354755.patch.09519744f1ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#discussion_r1928356695
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
> @@ -10,50 +13,90 @@
> [...]
> -    mkdir -p $out/bin
> +      function wrapTool {
> +        local tool="$1"
> +        local toolName="$2"
>  
> -    for tool in $unwrapped/bin/clang-*; do
> -      tool=$(basename "$tool")
> +        cp $tool $out/bin/$toolName.unwrapped

Usually (with e.g. `makeWrappe`) we call this `.$toolName-wrapped`.  I think we should follow the same convention here.
