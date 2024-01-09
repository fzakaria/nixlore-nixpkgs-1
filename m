From: "RobbieBuxton" <RobbieBuxton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dlib Build Issue: Doesn't actually build with cuda + others
Date: Tue, 09 Jan 2024 23:23:06 +0000
Message-ID: <279924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279924
X-GitHub-Login: RobbieBuxton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

#### Not building with CUDA
When you set `cudaSupport = True`, although it sets the CMAKE flag correctly the resulting package isn't actually built correctly as cmake can't find cuda so it unsets the flag. This is due to the incorrect usage of `pkgs.stdenv.mkDerivation` instead of `pkgs.cudaPackages.backendStdenv.mkDerivation` when building the cuda related packages. The correct usage can be seen in the [OpenCV](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/development/libraries/opencv/4.x.nix#L496) package. It also tries to build with CUDA by default which is wrong.

#### dlib takes fftw as a build input
Dlib hasn't supported fftw since [2015](https://github.com/davisking/dlib/blob/b0f6be80587b94585949f6943a7ee263394c2d15/docs/docs/release_notes.xml#L1280-L1309) however there are leftover references to it in cmake which might lead people to think it does support fftw. fftw should be removed.

#### Taking in openblas rather than blas and adding lapack
As mentioned in this [pr](https://github.com/NixOS/nixpkgs/pull/83888) it makes more sense to have `blas` as an input into `dlib` rather that `openblas` so that people can override it with other BLAS implementations e.g `mkl` more easily if they want to. The package was also missing lapack which should be added.

### Steps To Reproduce
Steps to reproduce the behavior:
Build the package, it tries to build with CUDA by default.

I made an example [repo](https://github.com/RobbieBuxton/dlib-nixpkgs-test) with a fairly simple nix flake that let's you switch between my patch and the original package.

### Fix
I have created a [PR](https://github.com/NixOS/nixpkgs/pull/279927) which fixes these issues.

### Expected behavior
For it to build with CUDA.

### Screenshots
How CMAKE fails
![Screenshot_20240109_230744](https://github.com/NixOS/nixpkgs/assets/67549526/f2baefdf-239c-4235-9a21-8689480be607)

For this simple c [code](https://github.com/RobbieBuxton/dlib-nixpkgs-test/blob/main/main.cpp)
```c
#include <iostream>
#include <opencv2/core.hpp>
#include <dlib/dnn.h>

int main()
{
    #ifdef DLIB_USE_CUDA
        std::cout << "Dlib is compiled with CUDA support." << std::endl;
    #else
        std::cout << "Dlib is not compiled with CUDA support." << std::endl;
    #endif

    #ifdef DLIB_USE_BLAS
        std::cout << "Dlib is compiled with BLAS support." << std::endl;
    #else
        std::cout << "Dlib is not compiled with BLAS support." << std::endl;
    #endif

    #ifdef DLIB_USE_LAPACK
        std::cout << "Dlib is compiled with LAPACK support." << std::endl;
    #else
        std::cout << "Dlib is not compiled with LAPACK support." << std::endl;
    #endif
    
    return 0;
}
```
switching from my fix to the original bugged package on 23.11 before openblas was added.

![Screenshot_20240109_231202](https://github.com/NixOS/nixpkgs/assets/67549526/9126b1fe-cd24-4988-b7af-877aebbfde41)

### Notify maintainers
@christopherpoole
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[robbieb@nixos:~/Random/dlib-nixpkgs-test]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.2451.2d2ea8eab9e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(robbieb): `""`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279924
