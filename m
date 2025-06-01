From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/all-packages.nix: add cc & ccChooser
Date: Sun, 01 Jun 2025 08:52:13 +0000
Message-ID: <409851.rc2118900726@nixpkgs.nixlore.dev>
In-Reply-To: <409851.rc2118821145@nixpkgs.nixlore.dev>
References: <409851@nixpkgs.nixlore.dev> <409851.rc2118821145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409851#discussion_r2118900726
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

We will be dropping CC from the stdenv in the future so this is one of those steps. All future use of `stdenv.cc` should be replaced with `cc`. It is a part of the stdenv and CC wrapper redesign which has been discussed on the stdenv team Matrix.
