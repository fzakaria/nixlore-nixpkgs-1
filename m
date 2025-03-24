From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lms: 3.62.1 -> 3.64.0
Date: Mon, 24 Mar 2025 13:39:09 +0000
Message-ID: <392230.c2748169547@nixpkgs.nixlore.dev>
In-Reply-To: <392230@nixpkgs.nixlore.dev>
References: <392230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392230#issuecomment-2748169547
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi.
Thanks for the PR.
I tried v3.64 and it works fine. It looks good to me. 👍

btw, does version 3.62.1 compiles for you? I can't build it

  3.62.1 build log:
```
In file included from /build/source/src/libs/core/impl/ChildProcessManager.hpp:26,
                 from /build/source/src/libs/core/impl/ChildProcessManager.cpp:20:
/build/source/src/libs/core/include/core/IChildProcessManager.hpp:24:10: fatal error: boost/asio/io_service.hpp: No such file or directory
   24 | #include <boost/asio/io_service.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [src/libs/core/CMakeFiles/lmscore.dir/build.make:135: src/libs/core/CMakeFiles/lmscore.dir/impl/ChildProcessManager.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/src/libs/core/impl/IOContextRunner.cpp:20:
/build/source/src/libs/core/include/core/IOContextRunner.hpp:42:48: error: 'work' is not a member of 'boost::asio::io_context'
   42 |         std::optional<boost::asio::io_context::work> _work;
      |                                                ^~~~
/build/source/src/libs/core/include/core/IOContextRunner.hpp:42:52: error: template argument 1 is invalid
   42 |         std::optional<boost::asio::io_context::work> _work;
      |                                                    ^
/build/source/src/libs/core/include/core/IOContextRunner.hpp:42:14: error: '<expression error>' in namespace 'std' does not name a type
   42 |         std::optional<boost::asio::io_context::work> _work;
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/libs/core/impl/IOContextRunner.cpp: In constructor 'lms::core::IOContextRunner::IOContextRunner(boost::asio::io_context&, std::size_t, std::string_view)':
/build/source/src/libs/core/impl/IOContextRunner.cpp:31:11: error: class 'lms::core::IOContextRunner' does not have any field named '_work'
   31 |         , _work{ ioContext }
      |           ^~~~~
/build/source/src/libs/core/impl/IOContextRunner.cpp: In member function 'void lms::core::IOContextRunner::stop()':
/build/source/src/libs/core/impl/IOContextRunner.cpp:67:9: error: '_work' was not declared in this scope; did you mean '_Fork'?
   67 |         _work.reset();
      |         ^~~~~
      |         _Fork
make[2]: *** [src/libs/core/CMakeFiles/lmscore.dir/build.make:177: src/libs/core/CMakeFiles/lmscore.dir/impl/IOContextRunner.cpp.o] Error 1
/build/source/src/libs/core/impl/http/SendQueue.cpp: In lambda function:
/build/source/src/libs/core/impl/http/SendQueue.cpp:67:29: error: no matching function for call to 'boost::asio::io_context::strand::dispatch(lms::core::http::SendQueue::SendQueue(boost::asio::io_context&, std::string_view)::<lambda(Wt::AsioWrapper::error_code, const Wt::Http::Message&)>::<lambda()>)'
   67 |             _strand.dispatch([this, ec, msg = std::move(msg)] {
      |             ~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   68 |                 onClientDone(ec, msg);
      |                 ~~~~~~~~~~~~~~~~~~~~~~
   69 |             });
      |             ~~               
In file included from /build/source/src/libs/core/impl/http/SendQueue.hpp:28,
                 from /build/source/src/libs/core/impl/http/SendQueue.cpp:20:
include/boost/asio/io_context_strand.hpp:168:8: note: candidate: 'template<class Function, class Allocator> void boost::asio::io_context::strand::dispatch(Function&&, const Allocator&) const'
include/boost/asio/io_context_strand.hpp:168:8: note:   candidate expects 2 arguments, 1 provided
make[2]: *** [src/libs/core/CMakeFiles/lmscore.dir/build.make:93: src/libs/core/CMakeFiles/lmscore.dir/impl/http/SendQueue.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:605: src/libs/core/CMakeFiles/lmscore.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/pvdk7n5zzw5z4chgdd6vi4w73rkzm3nw-lms-3.62.1.drv' failed with exit code 2;
       last 25 log lines:
       > /build/source/src/libs/core/impl/IOContextRunner.cpp: In constructor 'lms::core::IOContextRunner::IOContextRunner(boost::asio::io_context&, std::size_t, std::string_view)':
       > /build/source/src/libs/core/impl/IOContextRunner.cpp:31:11: error: class 'lms::core::IOContextRunner' does not have any field named '_work'
       >    31 |         , _work{ ioContext }
       >       |           ^~~~~
       > /build/source/src/libs/core/impl/IOContextRunner.cpp: In member function 'void lms::core::IOContextRunner::stop()':
       > /build/source/src/libs/core/impl/IOContextRunner.cpp:67:9: error: '_work' was not declared in this scope; did you mean '_Fork'?
       >    67 |         _work.reset();
       >       |         ^~~~~
       >       |         _Fork
       > make[2]: *** [src/libs/core/CMakeFiles/lmscore.dir/build.make:177: src/libs/core/CMakeFiles/lmscore.dir/impl/IOContextRunner.cpp.o] Error 1
       > /build/source/src/libs/core/impl/http/SendQueue.cpp: In lambda function:
       > /build/source/src/libs/core/impl/http/SendQueue.cpp:67:29: error: no matching function for call to 'boost::asio::io_context::strand::dispatch(lms::core::http::SendQueue::SendQueue(boost::asio::io_context&, std::string_view)::<lambda(Wt::AsioWrapper::error_code, const Wt::Http::Message&)>::<lambda()>)'
       >    67 |             _strand.dispatch([this, ec, msg = std::move(msg)] {
       >       |             ~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    68 |                 onClientDone(ec, msg);
       >       |                 ~~~~~~~~~~~~~~~~~~~~~~
       >    69 |             });
       >       |             ~~
       > In file included from /build/source/src/libs/core/impl/http/SendQueue.hpp:28,
       >                  from /build/source/src/libs/core/impl/http/SendQueue.cpp:20:
       > include/boost/asio/io_context_strand.hpp:168:8: note: candidate: 'template<class Function, class Allocator> void boost::asio::io_context::strand::dispatch(Function&&, const Allocator&) const'
       > include/boost/asio/io_context_strand.hpp:168:8: note:   candidate expects 2 arguments, 1 provided
       > make[2]: *** [src/libs/core/CMakeFiles/lmscore.dir/build.make:93: src/libs/core/CMakeFiles/lmscore.dir/impl/http/SendQueue.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:605: src/libs/core/CMakeFiles/lmscore.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix log /nix/store/pvdk7n5zzw5z4chgdd6vi4w73rkzm3nw-lms-3.62.1.drv
```
