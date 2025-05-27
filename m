From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Tue, 27 May 2025 15:05:52 +0000
Message-ID: <401753.rc2109456996@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2108928877@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2108928877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2109456996
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +          if [ -f src/CMakeLists.txt ]; then
> +            substituteInPlace src/CMakeLists.txt \
> +              --replace-fail "add_subdirectory(python_pybind11)" "# add_subdirectory(python_pybind11)"
> +          fi
> +    '';
> +
> +  # Add Python outputs when enabled
> +  outputs = [ "out" ] ++ lib.optionals enablePython [ "python" ];

by calling `nix build .#pythonPackages313.gz-math` I've got the following while `outputs = [ "out" ] ++ lib.optionals enablePython [ "python" ];` was commented out
```sh
warning: Git tree '/home/ulysses/projects/nix/nixpkgs' is dirty
error: builder for '/nix/store/9dqdf2sq2klchr38g8jm09w2icm9mrfp-gz-math-8.2.0.drv' failed with exit code 1;
       last 25 log lines:
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/include/gz/math8/gz/math.hh
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/include/gz/math8/gz/math/config.hh
       > -- Up-to-date: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/include/gz/math8/gz/math/detail
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/include/gz/math8/gz/math/detail/Sphere.hh
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/include/gz/math8/gz/math/detail/Cone.hh
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/include/gz/math8/gz/math/detail/Box.hh
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/include/gz/math8/gz/math/detail/AxisAlignedBoxHelpers.hh
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/include/gz/math8/gz/math/detail/Ellipsoid.hh
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/include/gz/math8/gz/math/detail/WellOrderedVector.hh
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/include/gz/math8/gz/math/detail/Capsule.hh
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/include/gz/math8/gz/math/detail/AxisIndex.hh
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/include/gz/math8/gz/math/detail/InterpolationPoint.hh
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/include/gz/math8/gz/math/detail/Error.hh
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/include/gz/math8/gz/math/detail/Cylinder.hh
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/lib/cmake/gz-math8-eigen3/gz-math8-eigen3-config.cmake
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/lib/cmake/gz-math8-eigen3/gz-math8-eigen3-config-version.cmake
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/lib/cmake/gz-math8-eigen3/gz-math8-eigen3-targets.cmake
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/lib/pkgconfig/gz-math8-eigen3.pc
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/include/gz/math8/gz/math/eigen3/Conversions.hh
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/include/gz/math8/gz/math/eigen3/Util.hh
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/include/gz/math8/gz/math/eigen3.hh
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/lib/cmake/gz-math8-all/gz-math8-all-config.cmake
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/lib/cmake/gz-math8-all/gz-math8-all-config-version.cmake
       > -- Installing: /nix/store/1my40y5fjim73qlrqn56rhaf38d30fmr-gz-math-8.2.0/lib/cmake/gz-math8-all/gz-math8-all-targets.cmake
       > mkdir: cannot create directory '/lib': Permission denied
       For full logs, run:
         nix log /nix/store/9dqdf2sq2klchr38g8jm09w2icm9mrfp-gz-math-8.2.0.drv
~/projects/nix/nixpkgs>                                                           
```
