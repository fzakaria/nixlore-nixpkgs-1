From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2024.11.1
Date: Thu, 12 Dec 2024 19:41:21 +0000
Message-ID: <363469.rc1882782672@nixpkgs.nixlore.dev>
In-Reply-To: <363469.rc1881406020@nixpkgs.nixlore.dev>
References: <363469@nixpkgs.nixlore.dev> <363469.rc1881406020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363469#discussion_r1882782672
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
> @@ -1,77 +1,94 @@
> [...]
> -  buildInputs = [ gtk4 libadwaita ];
> -
> -  runtimeDeps = [
> +  buildInputs = [
> +    libnick
> +    boost
> +    curl
> +    libsecret

The package fails to compile if either curl or libsecret are absent from `buildInputs`.  Don't know how to resolve this. 

Error log: My guess is that libparabolic needs libnick but libnick needs curl and libsecret present in the build environment still. 
```
CMake Error at /nix/store/4k2h9qsps52n1v56zq03yi67dwmxa81i-cmake-3.30.5/share/cmake-3.30/Modules/FindPackageHandleStandardArgs.cmake:233 (message):
  Could NOT find CURL (missing: CURL_LIBRARY CURL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/4k2h9qsps52n1v56zq03yi67dwmxa81i-cmake-3.30.5/share/cmake-3.30/Modules/FindPackageHandleStandardArgs.cmake:603 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/4k2h9qsps52n1v56zq03yi67dwmxa81i-cmake-3.30.5/share/cmake-3.30/Modules/FindCURL.cmake:203 (find_package_handle_standard_args)
  /nix/store/4k2h9qsps52n1v56zq03yi67dwmxa81i-cmake-3.30.5/share/cmake-3.30/Modules/CMakeFindDependencyMacro.cmake:76 (find_package)
  /nix/store/lnk6s092zi1ss9mf3sizlm8c1vrhhj79-libnick-2024.11.1/lib/cmake/libnick/libnickConfig.cmake:42 (find_dependency)
  libparabolic/CMakeLists.txt:39 (find_package)
```
