From: "Anton-4" <Anton-4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roc: init at alpha3
Date: Wed, 05 Mar 2025 18:48:29 +0000
Message-ID: <387308.rc1981997158@nixpkgs.nixlore.dev>
In-Reply-To: <387308.rc1981807134@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev> <387308.rc1981807134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308#discussion_r1981997158
X-GitHub-Login: Anton-4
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

> Are these used implicitly in the buildPhase? If they're just used in the postInstall step, then they don't need to be added as environment variables.

This sentence confuses me a little bit, they are not used in the buildPhase, but [roc expects them to be set](https://github.com/roc-lang/roc/blob/d653db4af82e27e4e51ba99d8abf6eae422ef132/crates/compiler/build/src/link.rs#L740) when users compile their roc project.
