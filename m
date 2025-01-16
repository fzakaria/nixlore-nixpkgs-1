From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enzyme: fix build for ClangEnzyme
Date: Thu, 16 Jan 2025 13:26:29 +0000
Message-ID: <373255.rc1918546853@nixpkgs.nixlore.dev>
In-Reply-To: <373255.patch.b6d9a73a5cba@nixpkgs.nixlore.dev>
References: <373255@nixpkgs.nixlore.dev> <373255.patch.b6d9a73a5cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373255#discussion_r1918546853
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/enzyme/package.nix b/pkgs/by-name/en/enzyme/package.nix
> @@ -20,15 +20,22 @@ llvmPackages.stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  nativeBuildInputs = [
> +  llvm = llvmPackages.llvm;
> +  clang = llvmPackages.clang-unwrapped;
> +
> +  buildInputs = [
>      cmake

cmake (and git? not sure) should stay in nativeBuildInputs, I think.
