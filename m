From: "rwxae" <rwxae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amnezia-vpn: fails to build
Date: Thu, 10 Jul 2025 21:36:53 +0000
Message-ID: <401074.c3059185816@nixpkgs.nixlore.dev>
In-Reply-To: <401074@nixpkgs.nixlore.dev>
References: <401074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401074#issuecomment-3059185816
X-GitHub-Login: rwxae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I get when I try to build it on `aarch64-darwin` system.

```sh
error: builder for '/nix/store/0vhnbbj7fl9yi9cy27ialzrrw1z5fynq-amnezia-vpn-4.8.6.0.drv' failed with exit code 2;
       last 25 log lines:
       >       SecureQSettings::qt_static_metacall(QObject*, QMetaObject::Call, int, void**) in mocs_compilation.cpp.o
       >       AppSplitTunnelingController::qt_static_metacall(QObject*, QMetaObject::Call, int, void**) in mocs_compilation.cpp.o
       >       ExportController::qt_static_metacall(QObject*, QMetaObject::Call, int, void**) in mocs_compilation.cpp.o
       >       ImportController::qt_static_metacall(QObject*, QMetaObject::Call, int, void**) in mocs_compilation.cpp.o
       >       ...
       >   "_qt_resourceFeatureZstd", referenced from:
       >       qCleanupResources_resources() in qrc_resources.cpp.o
       >       (anonymous namespace)::initializer::~initializer() in qrc_resources.cpp.o
       >       qCleanupResources_translations() in qrc_translations.cpp.o
       >       (anonymous namespace)::initializer::~initializer() in qrc_translations.cpp.o
       >   "_qt_version_tag_6_9", referenced from:
       >       _qt_version_tag_6_9_use in mocs_compilation.cpp.o
       >       _qt_version_tag_6_9_use in moc_rep_ipc_interface_replica.cpp.o
       >       _qt_version_tag_6_9_use in moc_rep_ipc_process_interface_replica.cpp.o
       >       _qt_version_tag_6_9_use in moc_rep_ipc_process_tun2socks_replica.cpp.o
       >       _qt_version_tag_6_9_use in QAead.cpp.o
       >       _qt_version_tag_6_9_use in QBlockCipher.cpp.o
       >       _qt_version_tag_6_9_use in QRsa.cpp.o
       >       ...
       >      (maybe you meant: _qt_version_tag_6_9_use)
       > ld: symbol(s) not found for architecture x86_64
       > clang++: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[2]: *** [client/CMakeFiles/AmneziaVPN.dir/build.make:16141: client/AmneziaVPN.app/Contents/MacOS/AmneziaVPN] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:227: client/CMakeFiles/AmneziaVPN.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix log /nix/store/0vhnbbj7fl9yi9cy27ialzrrw1z5fynq-amnezia-vpn-4.8.6.0.drv
error: 1 dependencies of derivation '/nix/store/k5dfmyvk2rz2xjl7y5q4lssizxhyli0d-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8lzmjzd330qjr4s0y3yw4x80zbh5iq94-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nqxy47in94kcv8lvixrgc74is0dlb764-darwin-system-25.11.e04a388.drv' failed to build
```

It works fine on linux though.
