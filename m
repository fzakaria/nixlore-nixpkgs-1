From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix samba-tool
Date: Mon, 27 Nov 2023 22:56:05 +0000
Message-ID: <269643.c1828764502@nixpkgs.nixlore.dev>
In-Reply-To: <269643@nixpkgs.nixlore.dev>
References: <269643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269643#issuecomment-1828764502
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to have broken cross-compilation:
> Build log `pkgsCross.aarch64-multiplatform.samba`
> 
> ```
> unpacking sources
> unpacking source archive /nix/store/585nvc4sfflc81w2nwplciv4nabvcvzr-samba-4.19.2.tar.gz
> source root is samba-4.19.2
> setting SOURCE_DATE_EPOCH to timestamp 1697465784 of file samba-4.19.2/docs/manpages/winexe.1
> patching sources
> applying patch /nix/store/ifgilzjj9kyv2m1kik1rr1i34i8p9h1d-4.x-no-persistent-install.patch
> patching file ctdb/wscript
> Hunk #1 succeeded at 854 (offset 40 lines).
> Hunk #2 succeeded at 892 (offset 40 lines).
> applying patch /nix/store/npsh8b7fc3hvb3vag41fmbxsq7m1hjxy-patch-source3__libads__kerberos_keytab.c.patch
> patching file source3/libads/kerberos_keytab.c
> Hunk #2 succeeded at 326 (offset 243 lines).
> applying patch /nix/store/w16z1hx9kzlz7v42f4x1wy0cdsnlz5np-4.x-no-persistent-install-dynconfig.patch
> patching file dynconfig/wscript
> Hunk #1 succeeded at 435 with fuzz 1 (offset 16 lines).
> applying patch /nix/store/xlss48c1b1z26qjm76qg7dqk6lm58zvi-4.x-fix-makeflags-parsing.patch
> patching file buildtools/wafsamba/samba_utils.py
> applying patch /nix/store/0n9l78842rpmrwnh5dh01skzn7jz7i8z-build-find-pre-built-heimdal-build-tools-in-case-of-.patch
> patching file wscript_configure_embedded_heimdal
> patching script interpreter paths in ./buildtools/bin
> ./buildtools/bin/waf: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/g9aznia5mjjwq3sdggibhms3xlvwmch0-python3-aarch64-unknown-linux-gnu-3.11.6/bin/python3"
> updateAutotoolsGnuConfigScriptsPhase
> updateAutotoolsGnuConfigScriptsPhase
> configuring
> waf configure flags: --prefix=/nix/store/5ahkw83zw68am0qfwfx4i7zg8blnd6rj-samba-aarch64-unknown-linux-gnu-4.19.2 --with-static-modules=NONE --with-shared-modules=ALL --enable-fhs --sysconfdir=/etc --localstatedir=/var --disable-rpath --without-ad-dc --without-ldap --without-ads --bundled-libraries=\!ldb\,\!pyldb-util\!talloc\,\!pytalloc-util\,\!tevent\,\!tdb\,\!pytdb --with-libunwind --with-profiling-data --bundled-libraries=\!asn1_compile\,\!compile_et configure --cross-compile --cross-execute=/nix/store/hvnzfhms1y6gkxp934mlalc9prnbp92w-qemu-8.1.2/bin/qemu-aarch64
> /nix/store/w94y79wvgk65h3mzjmnrhhwbyy1xfdcy-waf-setup-hook/nix-support/setup-hook: line 30: /nix/store/g9aznia5mjjwq3sdggibhms3xlvwmch0-python3-aarch64-unknown-linux-gnu-3.11.6/bin/python: cannot execute binary file: Exec format error
> ```
> 
> Haven't really looked into what's up here, but probably something related to splicing.

Hmm, I wonder if there has been hit some kind of edgecase with how crossbuilding inputs are handled. From what I can see, the python used in `nativeBuildInputs` was not from from `buildPackages` in the first place. Could you try to change it back to `python3Packages.python`, but only within nativeBuildInputs and see if it builds? I won't be able to look into it until tomorrow.
