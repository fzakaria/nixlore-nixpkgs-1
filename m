From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/all-packages.nix: add cc & ccChooser
Date: Sun, 01 Jun 2025 07:16:41 +0000
Message-ID: <409851.rc2118821145@nixpkgs.nixlore.dev>
In-Reply-To: <409851.patch.124de9e4c161@nixpkgs.nixlore.dev>
References: <409851@nixpkgs.nixlore.dev> <409851.patch.124de9e4c161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409851#discussion_r2118821145
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8227,6 +8227,43 @@ with pkgs;
> [...]
> +      pkgs.zig.cc or fallback
> +    else if useLLVM then
> +      pkgs.llvmPackages.clang or fallback
> +    else
> +      # NOTE: we shouldn't imply GCC, ideally we should either fallback, null, or error.
> +      pkgs.gcc or fallback;
> +
> +  # The C compiler to use

"The C compiler to use" -- under what circumstances exactly? Is it a statement about the present or aspirational?

Do I understand that this takes precedence over what's in the standard stdenv? Does it actually do that on linux? I still see for example this (below), did it get missed?

https://github.com/NixOS/nixpkgs/blob/0ef29681a124ede2135ad259726a3a9f28737b0d/pkgs/stdenv/linux/default.nix#L753
