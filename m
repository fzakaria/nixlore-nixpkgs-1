From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Wed, 28 Aug 2024 15:08:04 +0000
Message-ID: <327982.c2315630004@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2315630004
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I have done my best I could for now but if someone can give a package of the surfer cli then I can continue.
Btw it uses pnpm instead of npm.
```nix
{lib, stdenv, pnpm, nodejs, fetchurl, fetchFromGitHub}:
let 
  firefox-version = "129.0.2";
  firefox-src = fetchurl {
    url = "mirror://mozilla/firefox/releases/${firefox-version}/source/firefox-${firefox-version}.source.tar.xz";
    hash = "sha512-9oBah+XLTkN1g5FuPsGzEtxz7sX8Bs56A4sTvXxoJ7GM84PDBkXZZiPOQWdTUfMCPsa5+J1nbxyImZTq558sEw==";
  };
in 
stdenv.mkDerivation rec { 
  pname = "zen-browser";
  version = "1.0.0-a.32";

  nativeBuildInputs = [
    pnpm.configHook
    nodejs
  ];

  src = fetchFromGitHub {
    owner = "zen-browser";
    repo = "desktop";
    rev = version;
    hash = "sha256-ryN+Ca0IIybnGWnlSCkstnYBfahvsU/XwR8V0VSB6KA=";
    fetchSubmodules = true;
  };

  pnpmDeps = pnpm.fetchDeps {
    pname = "${pname}-pnpm-deps";
    inherit src version;
    hash = "sha256-gVKWHxzCY89n2CJRCA2f5vlgmHSYgRsCK8sWKCLf5Hk=";
  };


  # Provides Firefox source required to build
  preBuild = ''
    mkdir -p .surfer/engine
    cp -r ${firefox-src} .surfer/engine/firefox-${firefox-version}.source.tar.xz
    pnpm run bootstrap && pnpm run import
  '';

  buildPhase = ''
    #TODO: Lanaguage Pack support
    # Build language Packs

    # Build Zen Browser
    pnpm build
  '';

  installPhase = ''
    #TODO: Find out where zen builds to.
  '';

  meta = with lib; {
    description = "A browser for the future";
    homepage = "";
    license = licenses.mpl20;
    platforms = platforms.all;
  };

  
}
 ```
 
 just to note I just provided an example meta. When the package get's released it will be actual meta.
