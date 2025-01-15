From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Gem5
Date: Wed, 15 Jan 2025 04:49:33 +0000
Message-ID: <348629.c2591645715@nixpkgs.nixlore.dev>
In-Reply-To: <348629@nixpkgs.nixlore.dev>
References: <348629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348629#issuecomment-2591645715
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I have a draft of this. I'm not 100% sure if I've split things up right/included everything someone might want to expose as a package though. The current layout is one main gem5 package that just contains a binary:

```nix
{ boost
, capstone
, fetchFromGitHub
, gperftools
, hdf5-cpp
, isa ? "X86"
, lib
, libpng
, m4
, protobuf_21
, python3
, scons
, stdenv
, variant ? "opt"
, zlib
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "gem5-${isa}-${variant}";
  version = "24.1.0.1";

  src = fetchFromGitHub {
    owner = "gem5";
    repo = "gem5";
    tag = "v${finalAttrs.version}";
    hash = "sha256-Q7+LuCGUINvsuF7GyiEC7/veADTVi1FpkUXajl2TDkA=";
  };

  patches = [ ./include-algorithm.patch ];

  nativeBuildInputs = [ m4 python3 scons ];

  buildInputs = [
    boost
    capstone
    gperftools # provides tcmalloc
    hdf5-cpp
    libpng
    protobuf_21
    zlib
  ];

  buildFlags = [ "build/${isa}/gem5.${variant}" ];

  enableParallelBuilding = true;

  preBuild = ''
    patchShebangs .
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    cp build/${isa}/gem5.${variant} $out/bin/
    cp -r include $out/include

    runHook postInstall
  '';

  meta = {
    description =
      "A modular platform for computer-system architecture research";
    homepage = "https://www.gem5.org/";
    license = lib.licenses.bsd3;
    platforms = lib.platforms.linux;
    mainProgram = "gem5";
  };
})
```

And then a separate python package for m5:

```nix
{ buildPythonPackage, gem5, lib, python3 }:
buildPythonPackage {
  pname = "m5";
  inherit (gem5) version src;
  format = "other";
  installPhase = ''
    mkdir -p $out/${python3.sitePackages}
    cp -r src/python/m5 $out/${python3.sitePackages}/m5
  '';
  postInstall = ''
    export PYTHONPATH=$out/${python3.sitePackages}:$PYTHONPATH
  '';
}
```

Does this seem right or is there anything I might've missed/another way to structure things? Maybe [M5ops](https://www.gem5.org/documentation/general_docs/m5ops/) should also be supported... should that be a separate package then? It seems like it's built completely independently of the main gem5 binary, right?
