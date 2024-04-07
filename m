From: "stupidcomputer" <stupidcomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_taskwarrior_2.6.2_=E2=86=92_3.0.0?=
Date: Sun, 07 Apr 2024 00:31:58 +0000
Message-ID: <300679.c2041252688@nixpkgs.nixlore.dev>
In-Reply-To: <300679@nixpkgs.nixlore.dev>
References: <300679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300679#issuecomment-2041252688
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like TaskWarrior did a rewrite of their database-backend-thing in Rust. Commentary follows:

* You have to do the `git submodule update --force` dance to get one of the submodules to load. The derivation does this.
* I've modified `pkgs/applications/misc/taskwarrior/default.nix` pursuant to this diff: 
```diff
diff --git a/pkgs/applications/misc/taskwarrior/default.nix b/pkgs/applications/misc/taskwarrior/default.nix
index 105d470d1..65af1fd93 100644
--- a/pkgs/applications/misc/taskwarrior/default.nix
+++ b/pkgs/applications/misc/taskwarrior/default.nix
@@ -1,14 +1,14 @@
-{ lib, stdenv, fetchFromGitHub, cmake, libuuid, gnutls, python3, xdg-utils, installShellFiles }:
+{ lib, stdenv, fetchFromGitHub, cmake, libuuid, gnutls, python3, xdg-utils, installShellFiles, corrosion, cargo, rustc }:

 stdenv.mkDerivation rec {
   pname = "taskwarrior";
-  version = "2.6.2";
+  version = "3.0.0";

   src = fetchFromGitHub {
     owner = "GothenburgBitFactory";
     repo = "taskwarrior";
     rev = "v${version}";
-    sha256 = "sha256-0YveqiylXJi4cdDCfnPtwCVOJbQrZYsxnXES+9B4Yfw=";
+    sha256 = "sha256-QopmxdezmPmyFyO5UrFi+M35LUteZy27hbnP7GqqEO8=";
     fetchSubmodules = true;
   };

@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
       --replace "xdg-open" "${lib.getBin xdg-utils}/bin/xdg-open"
   '';

-  nativeBuildInputs = [ cmake libuuid gnutls python3 installShellFiles ];
+  nativeBuildInputs = [ cmake libuuid gnutls python3 installShellFiles corrosion cargo rustc ];

   doCheck = true;
   preCheck = ''
```
* I added `corrosion` (a sort of FFI-type thing for C++ and Rust), `cargo`, and `rustc` as inputs to the package.

* Seems that one of their `CMakeLists` wants to pull in Corrosion manually. (`taskwarrior/src/tc/CMakeLists.txt` ([View on Github](https://github.com/GothenburgBitFactory/taskwarrior/blob/develop/src/tc/CMakeLists.txt))
```cmake
cmake_minimum_required (VERSION 3.22)

FetchContent_Declare (
    Corrosion
    GIT_REPOSITORY https://github.com/corrosion-rs/corrosion.git
    GIT_TAG v0.4.7
)
FetchContent_MakeAvailable(Corrosion)


(snipped)
```

According to the [Corrosion documentation](https://corrosion-rs.github.io/corrosion/setup_corrosion.html#subdirectory), you can clone Corrosion as a submodule. If you

```
$ cd src/tc
$ git submodule add https://github.com/corrosion-rs/corrosion.git
```
and modify CMakeLists.txt to read
```cmake
cmake_minimum_required (VERSION 3.22)

#FetchContent_Declare (
#    Corrosion
#    GIT_REPOSITORY https://github.com/corrosion-rs/corrosion.git
#    GIT_TAG v0.4.7
#)
#FetchContent_MakeAvailable(Corrosion)
add_subdirectory(./corrosion)

(snipped)
```
that problem is solved.

* This is where I'm stuck. When I compile `taskwarrior`, two errors occur in the build log:
```
[ 41%] Building CXX object src/CMakeFiles/task.dir/nag.cpp.o
    Updating crates.io index
warning: spurious network error (2 tries remaining): failed to resolve address for github.com: Temporary failure in name resolution; class=Net (12)
warning: spurious network error (1 tries remaining): failed to resolve address for github.com: Temporary failure in name resolution; class=Net (12)
error: Unable to update registry `crates-io`

Caused by:
  failed to fetch `https://github.com/rust-lang/crates.io-index`

Caused by:
  network failure seems to have happened
  if a proxy or similar is necessary `net.git-fetch-with-cli` may help here
  https://doc.rust-lang.org/cargo/reference/config.html#netgit-fetch-with-cli

Caused by:
  failed to resolve address for github.com: Temporary failure in name resolution; class=Net (12)
make[2]: *** [src/tc/CMakeFiles/_cargo-build_taskchampion-lib.dir/build.make:70: src/tc/CMakeFiles/_cargo-build_taskchampion-lib] Error 101
make[1]: *** [CMakeFiles/Makefile2:550: src/tc/CMakeFiles/_cargo-build_taskchampion-lib.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 42%] Building CXX object src/CMakeFiles/task.dir/recur.cpp.o
```
and
```
[ 89%] Building CXX object src/columns/CMakeFiles/columns.dir/ColWait.cpp.o
[ 91%] Linking CXX static library libcolumns.a
[ 91%] Built target columns
[ 92%] Linking CXX static library libcommands.a
[ 92%] Built target commands
make: *** [Makefile:156: all] Error 2
error: boost::bad_format_string: format-string is ill-formed
```

The first one is obviously the result of Nix's hermetic nature. Perhaps [https://github.com/cargo2nix/cargo2nix](cargo2nix) is of help here? The second error, though, is interesting. I don't know what it's for.

I've put my reproducible example in [stupidcomputer/nixpkgs](https://github.com/stupidcomputer/nixpkgs/tree/taskwarrior-rabbit-hunt/pkgs/applications/misc/taskwarrior) in the `taskwarrior-rabbit-hunt` branch. It contains an entire clone of the taskwarrior repo plus all the submodules and stuff.

### Next steps
* Breaking apart the `taskwarrior` package into `taskwarrior`, `libshared` (an ancillary library maintained by the maintainers of Taskwarrior), and `taskchampion` (their Rust-based database thing).
* Building `taskchampion` as a Rust package and then including it as a dependency to `taskwarrior`.
