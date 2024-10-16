From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyqt6: 6.7.0.dev2404081550 -> 6.8.0.dev2410061818
Date: Wed, 16 Oct 2024 09:53:33 +0000
Message-ID: <348697.c2416309676@nixpkgs.nixlore.dev>
In-Reply-To: <348697@nixpkgs.nixlore.dev>
References: <348697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348697#issuecomment-2416309676
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `pyqt6-webengine` has to be bumped to snapshot version as well. Otherwise, packages that depend on it (for example `calibre` and `anki`) fail to build with the following error message:
```
Checking runtime dependencies for PyQt6_WebEngine-6.7.0-cp38-abi3-manylinux_2_28_x86_64.whl
  - pyqt6>=6.2.0 not satisfied by version 6.8.0.dev2410141303
```
I tried to bump pyqt6-webengine via overlay:
```
        pyqt6-webengine = python-prev.pyqt6-webengine.overridePythonAttrs (oldAttrs: rec {
          version = "6.8.0.dev2410141308";
          src = prev.fetchurl {
            url = "https://riverbankcomputing.com/pypi/packages/PyQt6-WebEngine/PyQt6_WebEngine-${version}.tar.gz";
            hash = "sha256-dXFS7T+amM9ufhi0xgsg5DCY3f6neuqFvxpLADuS9dY=";
          };
          postPatch = oldAttrs.postPatch + ''
            # pythonRelaxDeps doesn't work and the wanted versions are not released AFAIK
            substituteInPlace pyproject.toml \
              --replace-fail "sip >=6.9, <7" "sip >=6.8.6, <7" \
              --replace-fail 'PyQt-builder >=1.17, <2' "PyQt-builder >=1.16, <2"
          '';
        });
```
but it fails to compile due to the following error:
```
/build/PyQt6_WebEngine-6.8.0.dev2410141308/sip/QtWebEngineCore/qwebengineframe.sip: In lambda function:
/build/PyQt6_WebEngine-6.8.0.dev2410141308/sip/QtWebEngineCore/qwebengineframe.sip:52:64: error: invalid use of incomplete type ‘class QVariant’
   52 |             res = sipCallMethod(NULL, a1, "N", new QVariant(arg), sipType_QVariant, NULL);
      |                                                                ^
In file included from /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore/qtypeinfo.h:9,
                 from /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore/qglobal.h:47,
                 from /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore/qmetatype.h:9,
                 from /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore/QMetaType:1,
                 from sipAPIQtWebEngineCore.h:33,
                 from sipQtWebEngineCoreQWebEngineFrame.cpp:24:
/nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore/qcontainerfwd.h:49:7: note: forward declaration of ‘class QVariant’
   49 | class QVariant;
      |       ^~~~~~~~
/build/PyQt6_WebEngine-6.8.0.dev2410141308/sip/QtWebEngineCore/qwebengineframe.sip: In lambda function:
/build/PyQt6_WebEngine-6.8.0.dev2410141308/sip/QtWebEngineCore/qwebengineframe.sip:79:64: error: invalid use of incomplete type ‘class QVariant’
   79 |             res = sipCallMethod(NULL, a2, "N", new QVariant(arg), sipType_QVariant, NULL);
      |                                                                ^
/nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore/qcontainerfwd.h:49:7: note: forward declaration of ‘class QVariant’
```
