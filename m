From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.6.1 -> 6.6.2
Date: Thu, 15 Feb 2024 16:07:29 +0000
Message-ID: <288842.c1946423014@nixpkgs.nixlore.dev>
In-Reply-To: <288842@nixpkgs.nixlore.dev>
References: <288842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288842#issuecomment-1946423014
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think this broke qt6.qtbase on Darwin: https://hydra.nixos.org/build/249798221

```
CMake Error at cmake/QtPublicAppleHelpers.cmake:718 (message):
  Can't determine darwin macosx SDK version.  Error:
Call Stack (most recent call first):
  cmake/QtAutoDetectHelpers.cmake:305 (_qt_internal_get_apple_sdk_version)
  cmake/QtAutoDetectHelpers.cmake:480 (qt_auto_detect_darwin)
  cmake/QtAutoDetect.cmake:5 (qt_internal_setup_autodetect)
  CMakeLists.txt:69 (include)
```

Caused by https://github.com/qt/qtbase/commit/d84133fac8ceeb90a010642ffbda503cde53438a.

```cmake
        execute_process(COMMAND /usr/bin/xcrun --sdk ${sdk_name} ${xcrun_version_arg}
                        OUTPUT_VARIABLE sdk_version
                        ERROR_VARIABLE xcrun_error)
        if(NOT sdk_version)
            message(FATAL_ERROR
                    "Can't determine darwin ${sdk_name} SDK version. Error: ${xcrun_error}")
        endif()
```
