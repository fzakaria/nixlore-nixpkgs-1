From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roc: init at alpha3
Date: Thu, 13 Mar 2025 23:51:51 +0000
Message-ID: <387308.rc1994444026@nixpkgs.nixlore.dev>
In-Reply-To: <387308.rc1981807134@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev> <387308.rc1981807134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308#discussion_r1994444026
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    in
> +    ''
> +      export LLVM_SYS_${llvmMajorMinorStr}_PREFIX=${llvmPackages.llvm.dev}
> +    '';
> +
> +  # help roc find glibc files
> +  glibcPath = if stdenv.isLinux then "${glibc.out}/lib" else "";
> +  libGccSPath = if stdenv.isLinux then "${stdenv.cc.cc.lib}/lib" else "";

Since these variables are expected, then they are indeed correctly placed in the derivation. 

This line just needs to use `lib.optionalString` instead of `if (conf) then "str" else ""`.
