From: "Nobody-alias-N" <Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: slade
Date: Thu, 27 Mar 2025 16:00:53 +0000
Message-ID: <374878.c2758578234@nixpkgs.nixlore.dev>
In-Reply-To: <374878@nixpkgs.nixlore.dev>
References: <374878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374878#issuecomment-2758578234
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I made the pr the pr was working on unstable and master branch, but not on 24.11
I glanced over the fact that the issue was reported on 24.11 since the issue related to `wxwidgets`
was not present in newer branches at that time,
I am sorry, the answer to this issue should have been trying to find the pr what fixed it on the newer branch and backport it.
But now there is a newer issue.

The newer issue I was talking about, the issue I found today after your comment is (see the log):
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/l470rjcpwgg171bs7wmxfq41z8ard6zn-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/9g3gz3br5q9lmwq55ks5l0wycc2fkk7c-slade-3.2.7/share/loca>
-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- wx-config used is: /nix/store/46rwb13dcgl0z2ql07xbjzp2rmjrply0-wxwidgets-3.2.6/bin/wx-config
-- wxWidgets version is: 3.2.6
-- gtk version is: 3
-- Found wxWidgets: -L/nix/store/46rwb13dcgl0z2ql07xbjzp2rmjrply0-wxwidgets-3.2.6/lib;-pthread;;;-L/nix/store/ylzpk54f82kc888pr4325ynshk48la6i-libglvnd-1.7.0/lib;-L/nix/store/q6063jl4mgbz9fk8hnfy1l5m8y9vldl5-glu-9.0.3/lib;-lwx_gtk3u_aui-3.2;-lwx_gtk3u_gl-3.2;-lwx_gtk3u_stc>
CMake Error at /nix/store/gyn8zrrgzk3h47izzlym76vqz0q2ymvd-sfml-3.0.0/lib/cmake/SFML/SFMLConfig.cmake:182 (message):
  Requested SFML configuration (Shared) was not found
Call Stack (most recent call first):
  cmake/unix.cmake:82 (find_package)
  src/CMakeLists.txt:42 (include)
CMake Error at cmake/unix.cmake:82 (find_package):
  Found package configuration file:
    /nix/store/gyn8zrrgzk3h47izzlym76vqz0q2ymvd-sfml-3.0.0/lib/cmake/SFML/SFMLConfig.cmake
  but it set SFML_FOUND to FALSE so package "SFML" is considered to be NOT
  FOUND.
Call Stack (most recent call first):
  src/CMakeLists.txt:42 (include)
-- Configuring incomplete, errors occurred!
```
