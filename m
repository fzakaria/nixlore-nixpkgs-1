From: "waynevanson" <waynevanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py_slvs: init at 1.0.6
Date: Fri, 12 Apr 2024 11:29:53 +0000
Message-ID: <303561.c2051581299@nixpkgs.nixlore.dev>
In-Reply-To: <303561@nixpkgs.nixlore.dev>
References: <303561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303561#issuecomment-2051581299
X-GitHub-Login: waynevanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the build script needs to be customized because CMAKE needs to run in the git submodule, not the root. Will figure out how to do this eventually.

Closes #303594 

```
error: builder for '/nix/store/ppqmj743ak5vpc9c7m04yiyk7h4419c5-python3.10-py-slvs-1.0.6.drv' failed with exit code 1;
       last 10 log lines:
       > fixing cmake files...
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/034v6bc63hdij55pj61rwx2lbzd8978p-python3.10-py-slvs-1.0.6/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/034v6bc63hdij55pj61rwx2lbzd8978p-python3.10-py-slvs-1.0.6/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/034v6bc63hdij55pj61rwx2lbzd8978p-python3.10-py-slvs-1.0.6/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/034v6bc63hdij55pj61rwx2lbzd8978p-python3.10-py-slvs-1.0.6/share/doc/py-slvs -DCMAKE_INSTALL_INFODIR=/nix/store/034v6bc63hdij55pj61rwx2lbzd8978p-python3.10-py-slvs-1.0.6/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/034v6bc63hdij55pj61rwx2lbzd8978p-python3.10-py-slvs-1.0.6/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/034v6bc63hdij55pj61rwx2lbzd8978p-python3.10-py-slvs-1.0.6/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/034v6bc63hdij55pj61rwx2lbzd8978p-python3.10-py-slvs-1.0.6/include -DCMAKE_INSTALL_SBINDIR=/nix/store/034v6bc63hdij55pj61rwx2lbzd8978p-python3.10-py-slvs-1.0.6/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/034v6bc63hdij55pj61rwx2lbzd8978p-python3.10-py-slvs-1.0.6/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/034v6bc63hdij55pj61rwx2lbzd8978p-python3.10-py-slvs-1.0.6/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/ranlib -DCMAKE_AR=/nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/034v6bc63hdij55pj61rwx2lbzd8978p-python3.10-py-slvs-1.0.6
       > CMake Warning:
       >   Ignoring extra path from command line:
       >
       >    ".."
       >
       > 
       > CMake Error: The source directory "/build/source" does not appear to contain CMakeLists.txt.
       > Specify --help for usage, or press the help button on the CMake GUI.
       For full logs, run 'nix log /nix/store/ppqmj743ak5vpc9c7m04yiyk7h4419c5-python3.10-py-slvs-1.0.6.drv'.
```
