From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Sat, 25 Jan 2025 10:22:41 +0000
Message-ID: <354755.rc1929518400@nixpkgs.nixlore.dev>
In-Reply-To: <354755.rc1928358407@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev> <354755.rc1928358407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#discussion_r1929518400
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
> @@ -10,50 +13,90 @@
> [...]
> -    substituteAll ${./wrapper} $out/bin/clangd
> -    chmod +x $out/bin/clangd
> +        wrapTool $tool $toolName
> +      done
>  
> -    runHook postInstall
> -  '';
> +      ln -s ${clang-unwrapped.lib}/lib $out/lib

kk, explained
