From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gbenchmark: 1.8.5 -> 1.9.0, disable `-Werror`, tweaks
Date: Tue, 01 Oct 2024 15:29:02 +0000
Message-ID: <345705.rc1783083100@nixpkgs.nixlore.dev>
In-Reply-To: <345705.rc1782970080@nixpkgs.nixlore.dev>
References: <345705@nixpkgs.nixlore.dev> <345705.rc1782970080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345705#discussion_r1783083100
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gbenchmark/default.nix b/pkgs/development/libraries/gbenchmark/default.nix
> @@ -2,31 +2,40 @@
> [...]
> +    # reason, going through even when C++14 was being used and
> +    # breaking the build on Darwin by triggering warnings about using
> +    # C++17 features.
> +    #
> +    # This might be a problem with our Clang, as it does not reproduce
> +    # with Xcode, but since `-Werror` is painful for us anyway and
> +    # upstream exposes a CMake flag to turn it off, we just use that.
> +    (lib.cmakeBool "BENCHMARK_ENABLE_WERROR" false)

Bit late now, sadly :( but if you want me to send a PR dropping the comment I can.
