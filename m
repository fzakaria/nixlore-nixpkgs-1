From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Sun, 17 Mar 2024 11:43:54 +0000
Message-ID: <276937.c2002424714@nixpkgs.nixlore.dev>
In-Reply-To: <276937@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#issuecomment-2002424714
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
{ lib
, fetchFromGitHub
, python3Packages
, qt5
, wrapGAppsHook
}:

python3Packages.buildPythonApplication rec {
  pname = "buttermanager";
  version = "2.5.1";

  format = "pyproject";

  src = fetchFromGitHub {
    owner = "egara";
    repo = "buttermanager";
    rev = version;
    hash = "sha256-MLYJt7OMYlTFk8FCAlZJ1RGlFFXKfeAthWGp4JN+PfY=";
  };

  nativeBuildInputs = [ wrapGAppsHook qt5.wrapQtAppsHook ];

  qtWrapperArgs = [
    "--set QT_QPA_PLATFORM_PLUGIN_PATH ${qt5.qtbase.bin}/lib/qt-${qt5.qtbase.version}/plugins/platforms"
  ];

  propagatedBuildInputs = with python3Packages; [
    pyqt5
    pyyaml
    sip
    tkinter
    setuptools
  ];

  meta = with lib; {
    description = "Btrfs tool for managing snapshots, balancing filesystems and upgrading the system safetly";
    homepage = "https://github.com/egara/buttermanager";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ t4ccer ];
    mainProgram = "buttermanager";
  };
}
```

Switching to this and tinkering with the settings (didn't used buttermanager before) looks like this would work as well and use the nixos wrapper-helper, WDYT? :)

And sorry that it wasn't reviewed/picked up in a long time - I will make sure to at least finish my review and post it to discourse afterwards 🙏🏻
