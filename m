From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/all-packages.nix: add cc & ccChooser
Date: Sun, 01 Jun 2025 19:51:51 +0000
Message-ID: <409851.rc2119506182@nixpkgs.nixlore.dev>
In-Reply-To: <409851.rc2118821145@nixpkgs.nixlore.dev>
References: <409851@nixpkgs.nixlore.dev> <409851.rc2118821145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409851#discussion_r2119506182
X-GitHub-Login: RossComputerGuy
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

Ok, so what should be changed then?
