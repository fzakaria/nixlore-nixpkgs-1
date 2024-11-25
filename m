From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relive: init at 1.0.4687
Date: Mon, 25 Nov 2024 14:42:17 +0000
Message-ID: <299343.c2498209814@nixpkgs.nixlore.dev>
In-Reply-To: <299343@nixpkgs.nixlore.dev>
References: <299343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299343#issuecomment-2498209814
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@d3nwah Thank you for your clarity! I've made adjustments to the package which should resolve all issues for the nix package. I've tested on a blank slate with the GOG and Zoom-Platform versions of the game and the process makes total sense now. (Launch the desktop file, user is prompted for file location. Once entered, a file called `install_folder` is written to xdg-config/relive-ao & xdg-config/relive-ae with the path.)

@ByteSudoer Please apply the below changes to the package. 

There's a not-pleasant `relive` substitute in there based on whitespace that I tried to make cleaner, but apparently `substituteInPlace` doesn't support regex. I tried doing it with `sed` too but that isn't substituting the `$out/bin` path properly. If anyone has any suggestions on that, please suggest them! The whitespace check is necessary because the script is trying to set a CONFIG env var with `relive` in it.

``` nix
{
  lib,
  fetchFromGitHub,
  stdenv,
  cmake,
  fluidsynth,
  glew,
  zenity,
  libX11,
  libXrandr,
  libXinerama,
  libXext,
  SDL2,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "relive";
  version = "1.0.4687";

  src = fetchFromGitHub {
    owner = "AliveTeam";
    repo = "alive_reversing";
    rev = "appveyor_${finalAttrs.version}";
    fetchSubmodules = true;
    hash = "sha256-4dZ4efxqdK/MJauQwQVBiz/AeqeCnEDNYwOKbDzU1gY=";
  };

  nativeBuildInputs = [
    cmake
  ];

  buildInputs = [
    fluidsynth
    glew
    libX11
    libXrandr
    libXinerama
    libXext
    SDL2
    zenity
  ];

  postPatch = ''
    substituteInPlace assets/relive-ao assets/relive-ae \
      --replace-fail "zenity" "${lib.getExe' zenity "zenity"}" \
      --replace-fail "  relive" "  $out/bin/relive"
    substituteInPlace assets/relive-ao.desktop assets/relive-ae.desktop \
      --replace-fail "/usr/bin" "$out/bin"
  '';

  meta = {
    description = "Re-implementation of Oddworld: Abe's Exoddus and Oddworld: Abe's Oddysee";
    homepage = "https://github.com/AliveTeam/alive_reversing";
    maintainers = with lib.maintainers; [
      ByteSudoer
      keenanweaver
    ];
    license = lib.licenses.mit;
    mainProgram = "relive";
  };
})
```
Once this package is merged, I'll be glad to submit another PR to the upstream site with instructions on how to install it for nix and NixOS.
