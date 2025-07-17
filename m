From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: fix with structured attrs
Date: Thu, 17 Jul 2025 04:12:11 +0000
Message-ID: <425529.rc2212212113@nixpkgs.nixlore.dev>
In-Reply-To: <425529.patch.0bfaccdde33f@nixpkgs.nixlore.dev>
References: <425529@nixpkgs.nixlore.dev> <425529.patch.0bfaccdde33f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425529#discussion_r2212212113
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/17.nix b/pkgs/development/compilers/jetbrains-jdk/17.nix

The problem is still apparent
error: builder for '/nix/store/94s2ar6b1glgadlvs8cjlnlcb1hspxpd-jetbrains-jdk-jcef-21.0.6-b895.109.drv' failed with exit code 1;
       last 25 log lines:
       >   --with-hotspot-build-time=2024-09-14
       >   --with-copyright-year=2024
       >   --disable-absolute-paths-in-output
       >   --with-build-user=builduser'
       > + JCEF_PATH=./jcef_linux_x64
       > + WITH_DEBUG_LEVEL=--with-debug-level=release
       > + RELEASE_NAME=linux-x86_64-server-release
       > + jbr_name_postfix=
       > + case "$bundle_type" in
       > + do_reset_changes=1
       > + jbr_name_postfix=_jcef
       > + do_maketest=1
       > + '[' -z '' ']'
       > + do_configure
       > + is_musl
       > ++ ldd /bin/ls
       > ++ grep musl
       > ++ head -1
       > ++ cut -d ' ' -f1
       > ldd: /bin/ls: $No such file or directory
       > + libc=
       > + '[' -z ']'
       > + return 1
       > + LINUX_TARGET='      --build=x86_64-unknown-linux-gnu       --openjdk-target=x86_64-unknown-linux-gnu'
       > ./jb/project/tools/linux/scripts/mkimages_x64.sh: line 35: BOOT_JDK: unbound variable
       For full logs, run:
         nix log /nix/store/94s2ar6b1glgadlvs8cjlnlcb1hspxpd-jetbrains-jdk-jcef-21.0.6-b895.109.drv
