From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 2.0.9 -> 2.0.12
Date: Wed, 11 Jun 2025 06:36:29 +0000
Message-ID: <409742.c2961422160@nixpkgs.nixlore.dev>
In-Reply-To: <409742@nixpkgs.nixlore.dev>
References: <409742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409742#issuecomment-2961422160
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I also run into the same problem still building the package. I also thought I was cleanly building each time I removed the `build` directory from the source root, but apparently I was not. I had a go at it again. The following works (where-as it failed before the fix):

```
$ git clone https://github.com/bobvanderlinden/fwupd -b uefi-capsule-test
$ cd fwupd
$ nix develop github:GaetanLepage/nixpkgs/fwupd#fwupd
# Remove `(lib.mesonBool "plugin_uefi_capsule_splash" false)`
$ export mesonFlags="-Ddocs=enabled -Dsupported_build=enabled -Dsystemd_root_prefix=$PWD/outputs/out -Dinstalled_test_prefix=$PWD/outputs/installedTests --localstatedir=/var --sysconfdir=/etc -Dsysconfdir_install=$PWD/outputs/out/etc -Defi_os_dir=nixos -Dplugin_modem_manager=enabled -Dvendor_metadata=true -Dvendor_ids_dir=/nix/store/gk6r0f2h1bm0x058ai998ssg0jqhvmvi-hwdata-0.393/share/hwdata -Dumockdev_tests=disabled --libexecdir=$PWD/outputs/out/libexec -Dpassim=disabled -Dplugin_flashrom=disabled"
$ patchPhase
$ mesonConfigurePhase
$ mesonCheckPhase
```

That said, I wasn't able to get this working inside the Nix build yet. Enabling `plugin_uefi_capsule_splash` will run into other missing dependencies/issues.
