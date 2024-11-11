From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Doxygen update and clang 19
Date: Mon, 11 Nov 2024 11:15:39 +0000
Message-ID: <355080.rc1836510404@nixpkgs.nixlore.dev>
In-Reply-To: <355080.patch.5acd4703a101@nixpkgs.nixlore.dev>
References: <355080@nixpkgs.nixlore.dev> <355080.patch.5acd4703a101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355080#discussion_r1836510404
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/doxygen/default.nix b/pkgs/development/tools/documentation/doxygen/default.nix
> @@ -15,30 +15,34 @@
> [...]
> +      --replace-fail 'JAVACC_CHAR_TYPE=\"unsigned char\"' \
> +                     'JAVACC_CHAR_TYPE=\"char8_t\"' \
> +      --replace-fail "CMAKE_CXX_STANDARD 17" "CMAKE_CXX_STANDARD 20"
> +  '';
> +
> +  env = lib.optionalAttrs stdenv.cc.isClang {
> +    CXXFLAGS = "-Wno-error=missing-template-arg-list-after-template-kw";
> +  };

Let’s apply the upstream fix https://github.com/doxygen/doxygen/commit/cff64a87dea7596fd506a85521d4df4616dc845f instead, so that we’re forced to remove it on the next release rather than have this hang around forever.
