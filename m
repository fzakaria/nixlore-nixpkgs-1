From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] saber: init at 0.25.2
Date: Thu, 14 Nov 2024 09:51:07 +0000
Message-ID: <354119.rc1841894489@nixpkgs.nixlore.dev>
In-Reply-To: <354119.rc1841804768@nixpkgs.nixlore.dev>
References: <354119@nixpkgs.nixlore.dev> <354119.rc1841804768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354119#discussion_r1841894489
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/printing/printing.patch b/pkgs/development/compilers/dart/package-source-builders/printing/printing.patch
> @@ -3,15 +3,15 @@
>  @@ -16,6 +16,7 @@
>   set(PROJECT_NAME "printing")
>   project(${PROJECT_NAME} LANGUAGES CXX)
> - 
> -+set(PDFIUM_DIR $ENV{PDFIUM_DIR})

After staring at CMake docs for a bit, you might be able to get away with it in a more CMake-friendly way by replacing the `download_project` call with a `FetchContent_Declare` then `FetchContent_MakeAvailable`:
```diff
-include(../windows/DownloadProject.cmake)
-download_project(PROJ
-                 pdfium
-                 URL
-                 ${PDFIUM_URL})
+include(FetchContent)
+FetchContent_Declare(
+    pdfium
+    URL ${PDFIUM_URL}
+    URL_HASH <some-hash>
+)
+FetchContent_MakeAvailable(pdfium)
```
Then set these CMake flags:
```nix
  cmakeFlags = [
    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_PDFIUM" "${pdfium-binaries}")
  ];
```
Obviously, this is a lot of work, but it's technically less hacky ;)
