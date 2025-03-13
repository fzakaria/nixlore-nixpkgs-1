From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orthanc: init at 1.12.6, nixos/orthanc: init
Date: Thu, 13 Mar 2025 13:06:00 +0000
Message-ID: <385329.c2721191218@nixpkgs.nixlore.dev>
In-Reply-To: <385329@nixpkgs.nixlore.dev>
References: <385329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385329#issuecomment-2721191218
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as before, the previous issue has been fixed, there's a new one now: https://gist.github.com/drupol/5c2d9e24eac9c7867197757e5423a518

```
 > /nix/store/dh0m67pv8snfcx1ic18jzp0x4cb10zhc-binutils-2.43.1/bin/ld: /nix/store/k01fyygqcdzhq5l0hcirmzr1sqqs6zy1-dcmtk-3.6.9/lib/liboflog.a(oflog.cc.o):(.text+0x1511): more undefined references to `OFConsoleApplication::printError(char const*, int)' follow
 > /nix/store/dh0m67pv8snfcx1ic18jzp0x4cb10zhc-binutils-2.43.1/bin/ld: /nix/store/k01fyygqcdzhq5l0hcirmzr1sqqs6zy1-dcmtk-3.6.9/lib/liboflog.a(oflog.cc.o): in function `OFLog::reconfigure(OFCommandLine*) [clone .cold]':
 > (.text.unlikely+0x194): undefined reference to `OFTime::~OFTime()'
 > /nix/store/dh0m67pv8snfcx1ic18jzp0x4cb10zhc-binutils-2.43.1/bin/ld: (.text.unlikely+0x1ee): undefined reference to `OFDate::~OFDate()'
 > /nix/store/dh0m67pv8snfcx1ic18jzp0x4cb10zhc-binutils-2.43.1/bin/ld: /nix/store/k01fyygqcdzhq5l0hcirmzr1sqqs6zy1-dcmtk-3.6.9/lib/liboflog.a(globinit.cc.o): in function `_GLOBAL__sub_I_globinit.cc':
 > (.text.startup+0x9): undefined reference to `OFConsole::instance()'
 > /nix/store/dh0m67pv8snfcx1ic18jzp0x4cb10zhc-binutils-2.43.1/bin/ld: (.text.startup+0x1c): undefined reference to `OFConsole::instance()'
 > collect2: error: ld returned 1 exit status
 > make[2]: *** [CMakeFiles/MultitenantDicom.dir/build.make:268: libMultitenantDicom.so.1.12.6] Error 1
 > make[1]: *** [CMakeFiles/Makefile2:511: CMakeFiles/MultitenantDicom.dir/all] Error 2
 > make[1]: *** Waiting for unfinished jobs....
 > [ 61%] Linking CXX static library libCoreLibrary.a
 > [ 61%] Built target CoreLibrary
 > make: *** [Makefile:136: all] Error 2
 For full logs, run 'nix log /nix/store/s4vw90h19zqqzh0pk1hx7fd0iwcxyxn3-orthanc-1.12.6.drv'.
```
