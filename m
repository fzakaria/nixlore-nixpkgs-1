From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Sun, 17 Mar 2024 04:35:31 +0000
Message-ID: <296461.rc1527411471@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1527380174@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1527380174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1527411471
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libmambapy/default.nix b/pkgs/development/python-modules/libmambapy/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, ...
> +}:
> +buildPythonPackage rec {
> +  pname = "libmambapy";
> +  version = "1.5.7";
> +  pyproject = true;
> +  nativeBuildInputs = [ cmake ninja breakpointHook ];
> +  buildInputs = [ python libmamba pybind11 ];

-  pybind11 is a header only and it doesn't require the use of python to generate intermediate types. In cmake, python is only needed by by pybind11 to properly set the output library name. I've never cross compiled, so there's maybe something that I don't understand.

- Removing python worked.

- When I moved `libmamba` to `nativeBuildInputs`, I got this error:

```
CMake Error at libmambapy/CMakeLists.txt:15 (find_package):
  By not providing "Findlibmamba.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "libmamba",
  but CMake did not find one.

  Could not find a package configuration file provided by "libmamba" with any
  of the following names:

    libmambaConfig.cmake
    libmamba-config.cmake
```
I don't understand why this happens.
