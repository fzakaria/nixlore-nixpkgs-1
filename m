From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polonium: 0.6.0 -> 1.0b1
Date: Tue, 05 Mar 2024 11:17:25 +0000
Message-ID: <293465.c1978528087@nixpkgs.nixlore.dev>
In-Reply-To: <293465@nixpkgs.nixlore.dev>
References: <293465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293465#issuecomment-1978528087
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this still builds it against plasma5 and building against plasma6 will fail as we need to invoke kpackagetool.

I have been using a local package here (just for reference):

```nix
{ lib
, fetchFromGitHub
, buildNpmPackage
, qtbase
, plasma5Packages ? null
, kdePackages ? null
}:

# how to update:
# 1. check out the tag for the version in question
# 2. run `prefetch-npm-deps package-lock.json`
# 3. update npmDepsHash with the output of the previous step

let
  isQt5 = (lib.versions.major qtbase.version) == "5";

in
buildNpmPackage {
  pname = "polonium-git";
  version = "1.0.0.beta1";

  src = fetchFromGitHub {
    owner = "zeroxoneafour";
    repo = "polonium";
    rev =
      if isQt5
      then "dbb86e5e829d8ae57caf78cd3ef0606fdc1fbca5"
      else "32b8af8a65242e2f213c268ac4be9101321b0130";
    hash =
      if isQt5
      then "sha256-MKG255AtybzXLHaxaBjk6HhcMbgGUMPiNn5tjQDaLMQ="
      else "sha256-2uthjNhQm+hkRCPXGQm2LZunTj+J0SUuUfZL0PeRd4s=";
  };

  npmDepsHash =
    if isQt5
    then "sha256-NBEkn4wNV34YWyADtjWdhnUXEfe/xomeCoiWAmin4+M="
    else "sha256-kaT3Uyq+/JkmebakG9xQuR4Kjo7vk6BzI1/LffOj/eo=";

  # the installer does a bunch of stuff that fails in our sandbox, so just build here and then we
  # manually do the install
  postPatch = ''
    substituteInPlace Makefile \
      --replace-fail "build install cleanall" "res src"
  '';

  nativeBuildInputs = [ (if isQt5 then plasma5Packages else kdePackages).kpackage ];

  dontNpmBuild = true;

  dontWrapQtApps = true;

  installPhase = ''
    runHook preInstall

    kpackagetool${if isQt5 then "5" else "6"} --install pkg --packageroot $out/share/kwin/scripts

    runHook postInstall
  '';

  env.LANG = "C.UTF-8";

  meta = with lib; {
    description = "Auto-tiler that uses KWin ${if isQt5 then "5.27" else "6"}+ tiling functionality";
    license = licenses.mit;
    maintainers = with maintainers; [ peterhoeg ];
    inherit (kdePackages.kpackage.meta) platforms;
  };
}
```
