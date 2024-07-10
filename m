From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: kup from kf5 to kf6
Date: Wed, 10 Jul 2024 13:44:27 +0000
Message-ID: <300048.c2220549124@nixpkgs.nixlore.dev>
In-Reply-To: <300048@nixpkgs.nixlore.dev>
References: <300048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300048#issuecomment-2220549124
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I have this:
```nix
{ lib,
  stdenv,
  fetchFromGitLab,
  kdePackages,
  libgit2,
  cmake
}:

stdenv.mkDerivation rec{
  pname = "kup";
  version = "0.10.0";

  src = fetchFromGitLab {
    domain = "invent.kde.org";
    repo = pname;
    owner = "system";
    rev = "${pname}-${version}";
    sha256 = "sha256-G/GXmcQI1OBnCE7saPHeHDAMeL2WR6nVttMlKV2e01I=";
  };

  nativeBuildInputs = with kdePackages; [
    wrapQtAppsHook
    extra-cmake-modules
    cmake
  ];

  buildInputs = with kdePackages; [
    qtbase
    solid
    kio
    kidletime
    ki18n
    knotifications
    kcoreaddons
    kdbusaddons
    kconfig
    kjobwidgets
    kwidgetsaddons
    kxmlgui
    kcmutils

    plasma5support
    libplasma

    libgit2
  ];

  meta = with lib; {
    description = "Backup tool for KDE";
    homepage = "https://apps.kde.org/kup";
    license = licenses.gpl2Plus;
    maintainers = [ maintainers.pwoelfel ];
  };
}
```

But I got this error and dont understand how to solve:
```zsh
error: builder for '/nix/store/82qbnam4rf1cwdbv132nv2dyn6js61kr-kup-0.10.0.drv' failed with exit code 1;                                                                                                 
       last 25 log lines:                                                                                                                                                                                
       > -- No Qt5 qmake executable found. Can't check QT_INSTALL_PREFIX                                                                                                                                 
       > Installing in /nix/store/llqzkbm0hsj3bajkn1hfd5v0v6zzclpg-kup-0.10.0. Run /build/source/build/prefix.sh to set the environment for kup.                                                         
       > -- Looking for __GLIBC__                                                                                                                                                                        
       > -- Looking for __GLIBC__ - found                                                                                                                                                                
       > -- Performing Test _OFFT_IS_64BIT                                                                                                                                                               
       > -- Performing Test _OFFT_IS_64BIT - Success                                                                                                                                                     
       > -- Performing Test HAVE_DATE_TIME                                                                                                                                                               
       > -- Performing Test HAVE_DATE_TIME - Success                                                                                                                                                     
       > CMake Error at CMakeLists.txt:33 (find_package):                                                                                                                                                
       >   By not providing "FindQt5.cmake" in CMAKE_MODULE_PATH this project has                                                                                                                        
       >   asked CMake to find a package configuration file provided by "Qt5", but                                                                                                                       
       >   CMake did not find one.                                                                                                                                                                       
       >                                                                                                                                                                                                 
       >   Could not find a package configuration file provided by "Qt5" with any of                                                                                                                     
       >   the following names:                                                                                                                                                                          
       >                                                                                                                                                                                                 
       >     Qt5Config.cmake                                                                                                                                                                             
       >     qt5-config.cmake                                                                                                                                                                            
       >                                                                                                                                                                                                 
       >   Add the installation prefix of "Qt5" to CMAKE_PREFIX_PATH or set "Qt5_DIR"
       >   to a directory containing one of the above files.  If "Qt5" provides a
       >   separate development package or SDK, be sure it has been installed.
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/82qbnam4rf1cwdbv132nv2dyn6js61kr-kup-0.10.0.drv'.
```
