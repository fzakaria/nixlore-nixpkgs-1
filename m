From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.qt5.qtsvg
Date: Thu, 16 Jul 2026 10:11:00 +0000
Message-ID: <269756.c4990667325@nixpkgs.nixlore.dev>
In-Reply-To: <269756@nixpkgs.nixlore.dev>
References: <269756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269756#issuecomment-4990667325
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue for me on latest Git master:
```
[onny@nixos:~/projects/nixpkgs]$ nix build -L .#pkgsCross.riscv64.mumble
qtbase-riscv64-unknown-linux-gnu> structuredAttrs is enabled
qtsvg> structuredAttrs is enabled
qtsvg> Error: detected mismatched Qt dependencies:
qtsvg>     /nix/store/jqcd07dgnlg7cpadsvdp89dybia0sinn-qtbase-5.15.19-dev
qtsvg>     /nix/store/5bncq30y8fckyvfrl7jslqkimwk0h0nd-qtbase-5.15.19-dev
error: builder for '/nix/store/hl8g96s71gzi84b2l4s70rg6ygl1bmwj-qtsvg-5.15.19.drv' failed with exit code 1;
       last 4 log lines:
       > structuredAttrs is enabled
       > Error: detected mismatched Qt dependencies:
       >     /nix/store/jqcd07dgnlg7cpadsvdp89dybia0sinn-qtbase-5.15.19-dev
       >     /nix/store/5bncq30y8fckyvfrl7jslqkimwk0h0nd-qtbase-5.15.19-dev
       For full logs, run:
               nix log /nix/store/hl8g96s71gzi84b2l4s70rg6ygl1bmwj-qtsvg-5.15.19.drv
error: 1 dependencies of derivation '/nix/store/wqf8rqx51799sx33sw91p6467a4kfz6j-qtdeclarative-5.15.19.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4428kiz9x6asxhqjaz3jkwkn42nz1pq7-qtquickcontrols-5.15.19.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wzq8ss68z4afww1hm3apy759ck9hrgwm-qttools-5.15.19.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5w884mb6pyrib2vhiczfsrbqnanl050i-qtwayland-5.15.19.drv' failed to build
error: 1 dependencies of derivation '/nix/store/paaxvnfa6lyhd8h1abff5wz4i3j1hqm9-wrap-qt5-apps-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bbhw0w2qm8qjsbhgq1hnmzkwb2wzvcdj-mumble-riscv64-unknown-linux-gnu-1.5.901.drv' failed to build
```
