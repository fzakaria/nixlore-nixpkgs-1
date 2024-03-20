From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-bridge-gui: init at 3.9.1
Date: Wed, 20 Mar 2024 00:11:16 +0000
Message-ID: <295600.rc1531296864@nixpkgs.nixlore.dev>
In-Reply-To: <295600.rc1527201502@nixpkgs.nixlore.dev>
References: <295600@nixpkgs.nixlore.dev> <295600.rc1527201502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295600#discussion_r1531296864
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  pname = "protonmail-bridge-gui";
> +
> +  inherit (protonmail-bridge) version src;
> +
> +  patches = [
> +    ./use-nix-googletest.patch
> +    ./designator-order-fix.patch
> +  ];

This is the version of GCC they compiled the binaries in their Debian release with:
```
[nix-shell:~/Downloads/bridge/usr/lib/protonmail/bridge]$ readelf -p .comment bridge-gui

String dump of section '.comment':
  [     0]  GCC: (Debian 10.2.1-6) 10.2.1 20210110
```

So I tried `gcc10Stdenv` (gives GCC 10.5.0) in place of `stdenv` and even `gcc9Stdenv` in this derivation, still get this error without the patch:
```
protonmail-bridge-gui> FAILED: bridge-gui-tester/CMakeFiles/bridge-gui-tester.dir/GRPCService.cpp.o
protonmail-bridge-gui> /nix/store/qhpw32pz39y6i30b3vrbw5fw6zv5549f-gcc-wrapper-13.2.0/bin/g++ -DBRIDGE_APP_VERSION=\"3.9.1\" -DPROTOBUF_USE_DLLS -DQT_CORE_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_QMLINTEGRATION_LIB -DQT_QML_LIB -DQT_WIDGETS_LIB -I/build/source/internal/frontend/bridge-gui/build/bridge-gui-tester/bridge-gui-tester_autogen/include -I/build/source/internal/frontend/bridge-gui/bridge-gui-tester -I/build/source/internal/frontend/bridge-gui/bridgepp -isystem /nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/include/QtCore -isystem /nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/mkspecs/linux-g++ -isystem /nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/include/QtGui -isystem /nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/include/QtWidgets -isystem /nix/store/pjrzj2pkzgaghw7id8wi54i41gazh1gi-qtdeclarative-6.6.2/include/QtQml -isystem /nix/store/pjrzj2pkzgaghw7id8wi54i41gazh1gi-qtdeclarative-6.6.2/include/QtQmlIntegration -isystem /nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/include/QtNetwork -O3 -DNDEBUG -std=gnu++20 -fPIC -Winvalid-pch -include /build/source/internal/frontend/bridge-gui/build/bridge-gui-tester/CMakeFiles/bridge-gui-tester.dir/cmake_pch.hxx -MD -MT bridge-gui-tester/CMakeFiles/bridge-gui-tester.dir/GRPCService.cpp.o -MF bridge-gui-tester/CMakeFiles/bridge-gui-tester.dir/GRPCService.cpp.o.d -o bridge-gui-tester/CMakeFiles/bridge-gui-tester.dir/GRPCService.cpp.o -c /build/source/internal/frontend/bridge-gui/bridge-gui-tester/GRPCService.cpp
protonmail-bridge-gui> /build/source/internal/frontend/bridge-gui/bridge-gui-tester/GRPCService.cpp: In member function 'virtual grpc::Status GRPCService::RequestKnowledgeBaseSuggestions(grpc::ServerContext*, const google::protobuf::StringValue*, google::protobuf::Empty*)':
protonmail-bridge-gui> /build/source/internal/frontend/bridge-gui/bridge-gui-tester/GRPCService.cpp:368:30: error: designator order for field 'bridgepp::KnowledgeBaseSuggestion::url' does not match declaration order in 'bridgepp::KnowledgeBaseSuggestion'
protonmail-bridge-gui>   368 |         suggestions.push_back(        {
protonmail-bridge-gui>       |         ~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~
protonmail-bridge-gui>   369 |             .title = QString("Suggested link %1").arg(i),
protonmail-bridge-gui>       |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
protonmail-bridge-gui>   370 |             .url = QString("https://proton.me/support/bridge#%1").arg(i),
protonmail-bridge-gui>       |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
protonmail-bridge-gui>   371 |         });
protonmail-bridge-gui>       |         ~~
```

I couldn't even get it to build on a Debian VM because of https://github.com/ProtonMail/proton-bridge/issues/346. I'm not sure which build scripts they refer to [here](https://github.com/ProtonMail/proton-bridge/issues/462#issuecomment-1963568277), and they don't provide a CI/CD pipeline log, nor a Dockerfile. Without knowing their exact process to setup their build environment and/or Dockerfile it's difficult to say whether they get it to build with some compiler flag or if like you say, run into the same problem. Not being able to reproduce their build environment made me decide against opening a PR upstream at this stage. I'll update the comment next to the patch on the derivation, and maybe open an issue with them.
