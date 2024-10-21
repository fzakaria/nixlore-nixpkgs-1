From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xrootd: 5.6.6 -> 5.7.1
Date: Mon, 21 Oct 2024 08:49:39 +0000
Message-ID: <345954.c2426022892@nixpkgs.nixlore.dev>
In-Reply-To: <345954@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954#issuecomment-2426022892
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about not injecting `isa-l` to `buildInputs` on `aarch64-darwin`?

Unfortunately, no.
```
CMake Error at /nix/store/a7v65i1rs0jbdjq578pk9h689fif32sd-cmake-3.29.6/share/cmake-3.29/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find isal (missing: ISAL_LIBRARY ISAL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/a7v65i1rs0jbdjq578pk9h689fif32sd-cmake-3.29.6/share/cmake-3.29/Modules/FindPackageHandleStandardArgs.cmake:600 (_FPHSA_FAILURE_MESSAGE)
  cmake/Findisal.cmake:46 (find_package_handle_standard_args)
  cmake/XRootDFindLibs.cmake:132 (find_package)
  CMakeLists.txt:28 (include)


-- Configuring incomplete, errors occurred!
```
