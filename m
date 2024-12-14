From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcpelauncher-{client,ui-qt}: init at 1.1.2
Date: Sat, 14 Dec 2024 16:18:08 +0000
Message-ID: <365142.rc1885110909@nixpkgs.nixlore.dev>
In-Reply-To: <365142.r2503915394@nixpkgs.nixlore.dev>
References: <365142@nixpkgs.nixlore.dev> <365142.r2503915394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365142#discussion_r1885110909
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpelauncher-client/dont_download_nlohmann_json.patch b/pkgs/by-name/mc/mcpelauncher-client/dont_download_nlohmann_json.patch
> @@ -0,0 +1,21 @@
> [...]
> ++++ b/ext/json.cmake
> +@@ -1,15 +1 @@
> +-include(FetchContent)
> +-
> +-FetchContent_Declare(
> +-        nlohmann_json_ext
> +-        URL "https://github.com/nlohmann/json/releases/download/v3.7.3/include.zip"
> +-)

Cool thing about CMake: if it's using FetchContent, you can add flags to make it use prefetched dependencies — namely, set `FETCHCONTENT_FULLY_DISCONNECTED` to true, and [`FETCHCONTENT_SOURCE_DIR_<uppercased name>`](https://cmake.org/cmake/help/latest/module/FetchContent.html#variable:FETCHCONTENT_SOURCE_DIR_%3CuppercaseName%3E) to the path containing the dependency's source files:
```nix
  cmakeFlags = [
    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_NLOHMANN_JSON_EXT" "${fetchzip { ... }}")
  ];
```
Although, perhaps in the future we could also investigate into using [dependency providers](https://cmake.org/cmake/help/latest/command/cmake_language.html#dependency-providers) as a more flexible and robust way of intercepting FetchContent requests
