From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-patchelf: add support for __structuredAttrs
Date: Wed, 20 Dec 2023 18:24:29 +0000
Message-ID: <272752.c1864935923@nixpkgs.nixlore.dev>
In-Reply-To: <272752@nixpkgs.nixlore.dev>
References: <272752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272752#issuecomment-1864935923
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see, that's not a great test case then, because most code paths aren't actually exercised. `autoPatchelfHook` is most useful when providing libraries as dependencies.

I looked around a bit more and found `tonelib-jam` to be a better example. Here's my recommendation that also sets some `autoPatchelfHook` flags to influence its behavior:

```nix
{ stdenv
, fetchurl
, autoPatchelfHook
, dpkg
, freetype
}:

stdenv.mkDerivation {
  name = "auto-patchelf-test";

  src = fetchurl {
    url = "https://tonelib.net/download/221222/ToneLib-Jam-amd64.deb";
    sha256 = "sha256-c6At2lRPngQPpE7O+VY/Hsfw+QfIb3COIuHfbqqIEuM=";
  };

  unpackCmd = "dpkg -x $curSrc source";

  nativeBuildInputs = [
    dpkg
    autoPatchelfHook
  ];

  installPhase = ''
    mv usr $out
  '';

  buildInputs = [
    freetype
  ];

  autoPatchelfIgnoreMissingDeps = [
    "libGL.so.1"
    "libasound.so.2"
  ];

  runtimeDependencies = [
    "/some/dep"
    # This might only work with __structuredAttrs!
    "/a dep with a space"
  ];
}
```

You'll have to add an `installCheckPhase` still, but now you can verify both the result of `patchelf --print-interpreter` and `patchelf --print-rpath`.
