From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib: fix cross-compilation
Date: Thu, 16 Jan 2025 00:02:27 +0000
Message-ID: <374150.c2594178024@nixpkgs.nixlore.dev>
In-Reply-To: <374150@nixpkgs.nixlore.dev>
References: <374150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374150#issuecomment-2594178024
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failed for me with `nix build '.#pkgsCross.aarch64-multiplatform.tdlib'`.

log
last 25 log lines:
       > [  6%] Building CXX object tdutils/CMakeFiles/tdutils.dir/td/utils/port/UdpSocketFd.cpp.o
       > [  6%] Building CXX object tdutils/CMakeFiles/tdutils.dir/td/utils/port/uname.cpp.o
       > [  6%] Building CXX object tdutils/CMakeFiles/tdutils.dir/td/utils/port/user.cpp.o
       > [  6%] Building CXX object tdutils/CMakeFiles/tdutils.dir/td/utils/port/wstring_convert.cpp.o
       > [  7%] Building CXX object tdutils/CMakeFiles/tdutils.dir/td/utils/port/detail/Epoll.cpp.o
       > [  7%] Building CXX object tdutils/CMakeFiles/tdutils.dir/td/utils/port/detail/EventFdBsd.cpp.o
       > [  7%] Building CXX object tdutils/CMakeFiles/tdutils.dir/td/utils/port/detail/EventFdLinux.cpp.o
       > [  7%] Building CXX object tdutils/CMakeFiles/tdutils.dir/td/utils/port/detail/EventFdWindows.cpp.o
       > [  7%] Building CXX object tdutils/CMakeFiles/tdutils.dir/td/utils/port/detail/Iocp.cpp.o
       > [  8%] Building CXX object tdutils/CMakeFiles/tdutils.dir/td/utils/port/detail/KQueue.cpp.o
       > [  8%] Building CXX object tdutils/CMakeFiles/tdutils.dir/td/utils/port/detail/NativeFd.cpp.o
       > [  8%] Building CXX object tdutils/CMakeFiles/tdutils.dir/td/utils/port/detail/Poll.cpp.o
       > [  8%] Building CXX object tdutils/CMakeFiles/tdutils.dir/td/utils/port/detail/Select.cpp.o
       > [  9%] Building CXX object tdutils/CMakeFiles/tdutils.dir/td/utils/port/detail/ThreadIdGuard.cpp.o
       > [  9%] Building CXX object tdutils/CMakeFiles/tdutils.dir/td/utils/port/detail/ThreadPthread.cpp.o
       > make[2]: *** No rule to make target '/build/source/tdutils/generate/auto/mime_type_to_extension.cpp', needed by 'tdutils/CMakeFiles/tdutils.dir/generate/auto/mime_type_to_extension.cpp.o'.  Stop.
       > make[2]: *** Waiting for unfinished jobs....
       > [  9%] Building CXX object tdutils/CMakeFiles/tdutils.dir/td/utils/port/detail/WineventPoll.cpp.o
       > make[1]: *** [CMakeFiles/Makefile2:576: tdutils/CMakeFiles/tdutils.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [  9%] Linking CXX static library libtdtl.a
       > [  9%] Built target tdtl
       > [  9%] Linking C static library libtdsqlite.a
       > [  9%] Built target tdsqlite
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/7k1nsif1iqmmsmn5dwp5ny0idrawvlsw-tdlib-aarch64-unknown-linux-gnu-1.8.42.drv'.
