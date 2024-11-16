From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] {folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman}: 2024.03.11.00 -> 2024.11.18.00, refactor
Date: Sat, 16 Nov 2024 06:19:05 +0000
Message-ID: <356219.rc1844919638@nixpkgs.nixlore.dev>
In-Reply-To: <356219.rc1844204114@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev> <356219.rc1844204114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219#discussion_r1844919638
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +      (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
> +
> +      (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" (placeholder "dev"))
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      # Homebrew sets this, and the shared library build fails without
> +      # it. I don‘t know, either. It scares me.
> +      (lib.cmakeFeature "CMAKE_SHARED_LINKER_FLAGS" "-Wl,-undefined,dynamic_lookup")

I’ve since learned that although this option is deprecated, it doesn’t force a flat namespace, and it basically just makes `ld64` behave more like the GNU linker with regards to undefined symbols. An upstream fix to add the necessary libraries would be ideal, but the final executables are at least guaranteed to not have anything unbound.
