From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] {folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman}: 2024.03.11.00 -> 2024.11.18.00, refactor
Date: Fri, 15 Nov 2024 17:18:18 +0000
Message-ID: <356219.rc1844211087@nixpkgs.nixlore.dev>
In-Reply-To: <356219.rc1844204114@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev> <356219.rc1844204114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219#discussion_r1844211087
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

I think a combination of updating + building shared libraries breaks it. Homebrew sets it unconditionally: https://github.com/Homebrew/homebrew-core/commit/7307d8bf53e9c4100e9f52bca6191fb6f660aff8.
