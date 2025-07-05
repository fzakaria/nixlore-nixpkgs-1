From: "emmertex" <emmertex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] kdePackages: Gear 25.04.2 -> 25.04.3
Date: Sat, 05 Jul 2025 11:41:42 +0000
Message-ID: <422176.c3038817338@nixpkgs.nixlore.dev>
In-Reply-To: <422176@nixpkgs.nixlore.dev>
References: <422176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422176#issuecomment-3038817338
X-GitHub-Login: emmertex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compilation issue with kdenetwork or qtdeclarative

```
-- Build files have been written to: /build/kdenetwork-filesharing-25.04.3/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j32
[1/26] Generating org.kde.filesharing.samba.policy
[2/26] Generating ts...
[3/26] Generating mo...
[4/26] Automatic MOC for target authhelper
[5/26] Automatic MOC for target SambaAcl
[6/26] Automatic RCC for qml/qml.qrc
[7/26] Automatic MOC for target sambausershareplugin
[8/26] Automatic RCC for qml/qml.qrc
[9/26] Building CXX object samba/aclproperties/CMakeFiles/SambaAcl.dir/SambaAcl_autogen/CCBC4FUR7J/qrc_qml.cpp.o
[10/26] Building CXX object samba/filepropertiesplugin/CMakeFiles/sambausershareplugin.dir/sambausershareplugin_autogen/CCBC4FUR7J/qrc_qml.cpp.o
[11/26] Building CXX object samba/aclproperties/CMakeFiles/SambaAcl.dir/plugin.cpp.o
FAILED: samba/aclproperties/CMakeFiles/SambaAcl.dir/plugin.cpp.o 
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/g++ -DKCOREADDONS_LIB -DKF_DEPRECATED_WARNINGS_SINCE=0x60000 -DKF_DISABLE_DEPRECATED_BEFORE_AND_AT=0x>
In file included from /build/kdenetwork-filesharing-25.04.3/samba/aclproperties/plugin.cpp:7:
/nix/store/g0ahmk2wixwwibdb49p29l69vhm6ymwa-qtdeclarative-6.9.0/include/QtQml/QQmlApplicationEngine:1:10: fatal error: qqmlapplicationengine.h: No such file or directory
    1 | #include "qqmlapplicationengine.h" // IWYU pragma: export
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[12/26] Building CXX object samba/filepropertiesplugin/CMakeFiles/sambausershareplugin.dir/sambausershareplugin.cpp.o
FAILED: samba/filepropertiesplugin/CMakeFiles/sambausershareplugin.dir/sambausershareplugin.cpp.o 
/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/g++ -DKCOREADDONS_LIB -DKF_DEPRECATED_WARNINGS_SINCE=0x60000 -DKF_DISABLE_DEPRECATED_BEFORE_AND_AT=0x>
In file included from /build/kdenetwork-filesharing-25.04.3/samba/filepropertiesplugin/sambausershareplugin.cpp:13:
/nix/store/g0ahmk2wixwwibdb49p29l69vhm6ymwa-qtdeclarative-6.9.0/include/QtQml/QQmlApplicationEngine:1:10: fatal error: qqmlapplicationengine.h: No such file or directory
    1 | #include "qqmlapplicationengine.h" // IWYU pragma: export
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[13/26] Building CXX object samba/filepropertiesplugin/CMakeFiles/authhelper.dir/authhelper_autogen/mocs_compilation.cpp.o
[14/26] Building CXX object samba/filepropertiesplugin/CMakeFiles/authhelper.dir/authhelper.cpp.o
[15/26] Building CXX object samba/aclproperties/CMakeFiles/SambaAcl.dir/debug.cpp.o
[16/26] Building CXX object samba/aclproperties/CMakeFiles/SambaAcl.dir/aceobject.cpp.o
[17/26] Building CXX object samba/aclproperties/CMakeFiles/SambaAcl.dir/model.cpp.o
[18/26] Building CXX object samba/filepropertiesplugin/CMakeFiles/sambausershareplugin.dir/groupmanager.cpp.o
[19/26] Building CXX object samba/filepropertiesplugin/CMakeFiles/sambausershareplugin.dir/usermanager.cpp.o
[20/26] Building CXX object samba/filepropertiesplugin/CMakeFiles/sambausershareplugin.dir/model.cpp.o
[21/26] Building CXX object samba/aclproperties/CMakeFiles/SambaAcl.dir/SambaAcl_autogen/mocs_compilation.cpp.o
[22/26] Building CXX object samba/filepropertiesplugin/CMakeFiles/sambausershareplugin.dir/sambausershareplugin_autogen/mocs_compilation.cpp.o
In file included from /nix/store/nf1s35wx3jggz5xwc5xw6yjb2l4vcpc5-qcoro-0.12.0-dev/include/qcoro6/QCoro/Task:1,
                 from /build/kdenetwork-filesharing-25.04.3/build/samba/filepropertiesplugin/sambausershareplugin_autogen/EWIEGA46WW/../../../../../samba/fileproperties>
                 from /build/kdenetwork-filesharing-25.04.3/build/samba/filepropertiesplugin/sambausershareplugin_autogen/EWIEGA46WW/moc_permissionshelper.cpp:9,
                 from /build/kdenetwork-filesharing-25.04.3/build/samba/filepropertiesplugin/sambausershareplugin_autogen/mocs_compilation.cpp:4:
/nix/store/nf1s35wx3jggz5xwc5xw6yjb2l4vcpc5-qcoro-0.12.0-dev/include/qcoro6/qcoro/task.h:11:29: note: ‘#pragma message: The qcoro/task.h include header is deprecated an>
   11 |                             "You can define QCORO_NO_WARN_DEPRECATED_TASK_H to suppress this warning."
      |                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[23/26] Building CXX object samba/filepropertiesplugin/CMakeFiles/sambausershareplugin.dir/permissionshelper.cpp.o
In file included from /nix/store/nf1s35wx3jggz5xwc5xw6yjb2l4vcpc5-qcoro-0.12.0-dev/include/qcoro6/QCoro/Task:1,
                 from /build/kdenetwork-filesharing-25.04.3/samba/filepropertiesplugin/permissionshelper.h:13,
                 from /build/kdenetwork-filesharing-25.04.3/samba/filepropertiesplugin/permissionshelper.cpp:8:
/nix/store/nf1s35wx3jggz5xwc5xw6yjb2l4vcpc5-qcoro-0.12.0-dev/include/qcoro6/qcoro/task.h:11:29: note: ‘#pragma message: The qcoro/task.h include header is deprecated an>
   11 |                             "You can define QCORO_NO_WARN_DEPRECATED_TASK_H to suppress this warning."
      |                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.
```
