From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: OpenEXR python package
Date: Wed, 24 Jan 2024 22:45:34 +0000
Message-ID: <277515.c1909044781@nixpkgs.nixlore.dev>
In-Reply-To: <277515@nixpkgs.nixlore.dev>
References: <277515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277515#issuecomment-1909044781
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to follow the github action of whell
https://github.com/AcademySoftwareFoundation/openexr/blob/main/.github/workflows/python-wheels.yml

But it's still failing, maybe because of dependencies have to be static linked instead of dynamic linked
```nix
{
	pkgs ? import <nixpkgs> {}
}: 
let openexr = (pkgs.openexr_3.overrideAttrs (final: prev: 
  { 
    outputs = [ "out" ];
    cmakeFlags = prev.cmakeFlags ++ [
      "-DBUILD_SHARED_LIBS=OFF"
      "-DBUILD_TESTING=OFF"
      "-DCMAKE_BUILD_TYPE=Release"
      "-DCMAKE_INSTALL_LIBDIR=lib"
      "-DCMAKE_POSITION_INDEPENDENT_CODE=ON"
      "-DCMAKE_VERBOSE_MAKEFILE:BOOL=ON"
      "-DOPENEXR_BUILD_PYTHON=ON"
      "-DOPENEXR_BUILD_TOOLS=OFF"
     # "-DOPENEXR_FORCE_INTERNAL_DEFLATE=ON"
     # "-DOPENEXR_FORCE_INTERNAL_IMATH=ON"       # fails because of git submodule
      "-DOPENEXR_INSTALL_EXAMPLES=OFF"
    ];
    nativeBuildInputs = prev.nativeBuildInputs ++ [ pkgs.python3 ];
    doCheck = false;
    postInstall = ''
      ln -s ${pkgs.imath}/lib/pkgconfig/*.pc $out/lib/pkgconfig/
      ln -s ${pkgs.imath}/inlcude/Imath $out/include/Imath
    '';
  }));
in
pkgs.python311Packages.buildPythonPackage rec {
	pname = "OpenEXR";
	version = "1.3.9";
  src = openexr;
  doCheck = true;
  unpackPhase = ''
    runHook preUnpack
    ln -s $src ./openexr.install
    cp ${openexr.src + /src/wrappers/python}/*.py      ./
    cp ${openexr.src + /src/wrappers/python}/*.cpp     ./
  '';
  preBuild = ''
    substituteInPlace ./setup.py \
      --replace './openexr.install/include/OpenEXR' '${openexr}/include/OpenEXR' \
      --replace './openexr.install/include/Imath' '${pkgs.imath}/include/Imath'
  '';
	buildInputs = [
		openexr
		pkgs.imath
		pkgs.libdeflate
	];

  nativeBuildInputs = [
  	pkgs.pkg-config
  ];
}
```
