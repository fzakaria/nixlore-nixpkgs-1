From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixman: 0.42.2 -> 0.43.0
Date: Sat, 06 Jan 2024 11:18:40 +0000
Message-ID: <279141.c1879642133@nixpkgs.nixlore.dev>
In-Reply-To: <279141@nixpkgs.nixlore.dev>
References: <279141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279141#issuecomment-1879642133
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of tracking which features should be enabled on which CPU that require code like:
```nix
  # All auto-enabled have to be disabled explicitly on unsupported targets:
  #   https://gitlab.freedesktop.org/pixman/pixman/-/issues/88
  ++ lib.optional (!stdenv.hostPlatform.isAarch32) "-Dneon=disabled"
  ++ lib.optional (!stdenv.hostPlatform.isAarch32) "-Darm-simd=disabled"
  ++ lib.optional (!stdenv.hostPlatform.isAarch64) "-Da64-neon=disabled"
  # TODO: does not get enabled on `stdenv.hostPlatform.isLoongArch64`
  ++ [ "-Dloongson-mmi=disabled" ]
  ++ lib.optional (!stdenv.hostPlatform.isMips32) "-Dmips-dspr2=disabled"
  ++ lib.optional (!stdenv.hostPlatform.isPower) "-Dvmx=disabled"
  ++ lib.optional (!stdenv.hostPlatform.isx86) "-Dmmx=disabled"
  ++ lib.optional (!stdenv.hostPlatform.isx86) "-Dsse2=disabled"
  ++ lib.optional (!stdenv.hostPlatform.isx86) "-Dssse3=disabled"
```
I enabled `mesonAutoFeatures = "auto"` to rely on auto-detection by toolchain. Actual feature usage at runtime is defined by CPU capabilities, not the build-time configuration.
