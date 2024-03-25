From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Mon, 25 Mar 2024 02:34:59 +0000
Message-ID: <296284.rc1536995033@nixpkgs.nixlore.dev>
In-Reply-To: <296284.patch.aac3118ab56b@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.patch.aac3118ab56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1536995033
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/compiler-rt/default.nix b/pkgs/development/compilers/llvm/18/compiler-rt/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +  patches = [
> +    ./X86-support-extension.patch # Add support for i486 i586 i686 by reusing i386 config
> +    # ld-wrapper dislikes `-rpath-link //nix/store`, so we normalize away the
> +    # extra `/`.
> +    ./normalize-var.patch
> +    # Prevent a compilation error on darwin
> +    ./darwin-targetconditionals.patch

```suggestion
```
compile works without this
