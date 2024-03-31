From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] apparmor-utils: fix libapparmor.python cross-build
Date: Sun, 31 Mar 2024 04:13:31 +0000
Message-ID: <300404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300404
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `libapparmor.python` output fails to cross-build due to the supplied python environment (just containing `setuptools`) breaking the normal splicing of buildInputs and nativeBuildInputs. Additionally `python-check` needs to provide values and paths for targetPlatform while executable on the hostPlatform; luckily this can be achieved by using the targetPlatfrom's `python-check` instead of the `makeCWrapped` binary.

I'm not sure why but the shared library built by `setuptools` retains the platform name of the buildPlatform despite being the correct output for the targetPlatform. I'm just doing a simple rename to fix this but please let me know if anyone knows a more correct solution.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
  
  ## Testing
   - [x] legacyPackages.x86_64-linux.nixosTests.apparmor
   - [ ] legacyPackages.aarch64-linux.nixosTests.apparmor
   - [ ] legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.nixosTests.apparmor

---
GitHub: https://github.com/NixOS/nixpkgs/pull/300404
base-commit: 3c6768206ba0e6d7961383d9d9313ca4105b78b0
