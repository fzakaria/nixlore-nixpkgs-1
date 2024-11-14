From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: gridplayer
Date: Thu, 14 Nov 2024 11:49:10 +0000
Message-ID: <355260.c2476149601@nixpkgs.nixlore.dev>
In-Reply-To: <355260@nixpkgs.nixlore.dev>
References: <355260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355260#issuecomment-2476149601
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream seems abandoned and uses dependencies that I couldn't even coerce into building anymore (e.g. streamlink 6.2.1). Here's a partial attempt: it builds, but it complains about streamlink's mismatching API when ran:
```nix
{
  lib,
  python3,
  fetchFromGitHub,
  qt5,
  streamlink,
}:
let
  version = "0.5.3";
in
python3.pkgs.buildPythonApplication {
  pname = "gridplayer";
  inherit version;
  pyproject = true;

  src = fetchFromGitHub {
    owner = "vzhd1701";
    repo = "gridplayer";
    rev = "refs/tags/v${version}";
    hash = "sha256-HMPoVxtvvA22sO1JqKDjaP8GGeVF4CQJ8wLiULhs2uU=";
  };

  build-system = with python3.pkgs; [ poetry-core ];

  nativeBuildInputs = [
    qt5.wrapQtAppsHook
  ];

  buildInputs = [
    qt5.qtbase
  ];

  dependencies = with python3.pkgs; [
    pyqt5
    python-vlc
    yt-dlp
    pydantic_1
    streamlink
  ];

  pythonRemoveDeps = [
    "PyQt5-Qt5"
    "pyobjc-framework-Cocoa"
  ];

  pythonRelaxDeps = [
    "pyqt5"
    "python-vlc"
    "streamlink"
    "yt-dlp"
  ];

  pythonImportsCheck = [ "gridplayer" ];

  nativeCheckInputs = with python3.pkgs; [
    pytestCheckHook
  ];

  preFixup = ''
    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
  '';

  meta = {
    description = "Play videos side-by-side";
    homepage = "https://github.com/vzhd1701/gridplayer";
    changelog = "https://github.com/vzhd1701/gridplayer/releases/tag/v${version}";
    license = with lib.licenses; [ gpl3Plus ];
    maintainers = with lib.maintainers; [ pluiedev ];
    mainProgram = "gridplayer";
  };
}
```
