From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Wed, 01 Nov 2023 03:04:22 +0000
Message-ID: <262152.rc1378347516@nixpkgs.nixlore.dev>
In-Reply-To: <262152.patch.e8e45bc82ee3@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev> <262152.patch.e8e45bc82ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#discussion_r1378347516
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -0,0 +1,603 @@
> [...]
> +
> +    # On Darwin, using clang 6 to build fails because of a linker error (see #105573),
> +    # but using clang 7 fails because libarclite_macosx.a cannot be found when linking
> +    # the xcode_locator tool.
> +    # This patch removes using the -fobjc-arc compiler option and makes the code
> +    # compile without automatic reference counting. Caveat: this leaks memory, but
> +    # we accept this fact because xcode_locator is only a short-lived process used during the build.
> +    ./no-arc.patch

This might not be necessary anymore since we use a newer clang.
