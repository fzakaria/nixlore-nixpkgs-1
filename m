From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafill: init at 2.1.0; libzeep, date, mrc: init
Date: Wed, 04 Dec 2024 17:17:33 +0000
Message-ID: <328849.rc1869975341@nixpkgs.nixlore.dev>
In-Reply-To: <328849.patch.243856465c71@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev> <328849.patch.243856465c71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849#discussion_r1869975341
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libzeep/package.nix b/pkgs/by-name/li/libzeep/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postPatch = ''
> +    sed -i 's/\(find_package([^ ]*\) [^ )]* QUIET)/\1)/g' CMakeLists.txt
> +  '';
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [
> +    boost
> +    date

cmake still tries to fetch "date-populate":
```
CMake Error at /nix/store/gnycijn6s2glg4gr9cmnmdrcx846y3kp-cmake-3.30.5/share/cmake-3.30/Modules/FetchContent.cmake:1906 (message):
  CMake step for date failed: 1
Call Stack (most recent call first):
  /nix/store/gnycijn6s2glg4gr9cmnmdrcx846y3kp-cmake-3.30.5/share/cmake-3.30/Modules/FetchContent.cmake:1609 (__FetchContent_populateSubbuild)
  /nix/store/gnycijn6s2glg4gr9cmnmdrcx846y3kp-cmake-3.30.5/share/cmake-3.30/Modules/FetchContent.cmake:2145:EVAL:2 (__FetchContent_doPopulation)
  /nix/store/gnycijn6s2glg4gr9cmnmdrcx846y3kp-cmake-3.30.5/share/cmake-3.30/Modules/FetchContent.cmake:2145 (cmake_language)
  /nix/store/gnycijn6s2glg4gr9cmnmdrcx846y3kp-cmake-3.30.5/share/cmake-3.30/Modules/FetchContent.cmake:2384 (__FetchContent_Populate)
  CMakeLists.txt:118 (FetchContent_MakeAvailable)
```
