From: "rsa4046" <rsa4046@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Sat, 25 Jan 2025 20:28:21 +0000
Message-ID: <369777.c2614089756@nixpkgs.nixlore.dev>
In-Reply-To: <369777@nixpkgs.nixlore.dev>
References: <369777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369777#issuecomment-2614089756
X-GitHub-Login: rsa4046
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same `ceph` build failure here in unstable,
```
error: builder for '/nix/store/lmnvsg49akzmvwj417zgm7gk5qnzs458-ceph-19.2.0.drv' failed with exit code 2;
       last 25 log lines:
       > include/boost/asio/io_context.hpp:936:42: warning: '((const boost::asio::io_context::basic_executor_type<std::allocator<void>, 4>*)this)[5].boost::asio::io_context::basic_executor_type<std::allocator<void>, 4>::target_' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
       > In member function 'boost::asio::io_context* boost::asio::io_context::basic_executor_type<Allocator, Bits>::context_ptr() const [with Allocator = std::allocator<void>; long unsigned int Bits = 4]',
       >     inlined from 'boost::asio::io_context::basic_executor_type<Allocator, Bits>::~basic_executor_type() [with Allocator = std::allocator<void>; long unsigned int Bits = 4]' at include/boost/asio/io_context.hpp:523:22,
       >     inlined from 'boost::asio::executor_work_guard<Executor, typename std::enable_if<(! boost::asio::is_executor<T>::value), void>::type, typename std::enable_if<boost::asio::execution::is_executor<T>::value, void>::type>::~executor_work_guard() [with Executor = boost::asio::io_context::basic_executor_type<std::allocator<void>, 0>]' at include/boost/asio/executor_work_guard.hpp:202:70,
       >     inlined from 'std::pair<boost::asio::executor_work_guard<boost::asio::io_context::basic_executor_type<std::allocator<void>, 0>, void, void>, boost::asio::executor_work_guard<boost::asio::io_context::basic_executor_type<std::allocator<void>, 0>, void, void> >::~pair()' at /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/bits/stl_pair.h:284:12,
       >     inlined from 'virtual ceph::async::detail::CompletionImpl<boost::asio::io_context::basic_executor_type<std::allocator<void>, 0>, Objecter::CB_Linger_Map_Latest, void, boost::system::error_code, long unsigned int, long unsigned int>::~CompletionImpl()' at /build/ceph-19.2.0/src/common/async/completion.h:166:7,
       >     inlined from 'constexpr void std::destroy_at(_Tp*) [with _Tp = ceph::async::detail::CompletionImpl<boost::asio::io_context::basic_executor_type<allocator<void>, 0>, Objecter::CB_Linger_Map_Latest, void, boost::system::error_code, long unsigned int, long unsigned int>]' at /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/bits/stl_construct.h:88:18,
       >     inlined from 'static constexpr void std::allocator_traits<std::allocator<_Up> >::destroy(allocator_type&, _Up*) [with _Up = ceph::async::detail::CompletionImpl<boost::asio::io_context::basic_executor_type<std::allocator<void>, 0>, Objecter::CB_Linger_Map_Latest, void, boost::system::error_code, long unsigned int, long unsigned int>; _Tp = ceph::async::detail::CompletionImpl<boost::asio::io_context::basic_executor_type<std::allocator<void>, 0>, Objecter::CB_Linger_Map_Latest, void, boost::system::error_code, long unsigned int, long unsigned int>]' at /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/bits/alloc_traits.h:593:19,
       >     inlined from 'void ceph::async::detail::CompletionImpl<Executor1, Handler, T, Args>::destroy() [with Executor1 = boost::asio::io_context::basic_executor_type<std::allocator<void>, 0>; Handler = Objecter::CB_Linger_Map_Latest; T = void; Args = {boost::system::error_code, long unsigned int, long unsigned int}]' at /build/ceph-19.2.0/src/common/async/completion.h:225:27,
       >     inlined from 'static void ceph::async::detail::CompletionImpl<Executor1, Handler, T, Args>::operator delete(void*) [with Executor1 = boost::asio::io_context::basic_executor_type<std::allocator<void>, 0>; Handler = Objecter::CB_Linger_Map_Latest; T = void; Args = {boost::system::error_code, long unsigned int, long unsigned int}]' at /build/ceph-19.2.0/src/common/async/completion.h:248:45,
       >     inlined from 'virtual ceph::async::detail::CompletionImpl<boost::asio::io_context::basic_executor_type<std::allocator<void>, 0>, Objecter::CB_Linger_Map_Latest, void, boost::system::error_code, long unsigned int, long unsigned int>::~CompletionImpl()' at /build/ceph-19.2.0/src/common/async/completion.h:166:7:
       > include/boost/asio/io_context.hpp:936:42: warning: '((const boost::asio::io_context::basic_executor_type<std::allocator<void>, 4>*)this)[5].boost::asio::io_context::basic_executor_type<std::allocator<void>, 4>::target_' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
       > In member function 'boost::asio::io_context* boost::asio::io_context::basic_executor_type<Allocator, Bits>::context_ptr() const [with Allocator = std::allocator<void>; long unsigned int Bits = 4]',
       >     inlined from 'boost::asio::io_context::basic_executor_type<Allocator, Bits>::~basic_executor_type() [with Allocator = std::allocator<void>; long unsigned int Bits = 4]' at include/boost/asio/io_context.hpp:523:22,
       >     inlined from 'boost::asio::executor_work_guard<Executor, typename std::enable_if<(! boost::asio::is_executor<T>::value), void>::type, typename std::enable_if<boost::asio::execution::is_executor<T>::value, void>::type>::~executor_work_guard() [with Executor = boost::asio::io_context::basic_executor_type<std::allocator<void>, 0>]' at include/boost/asio/executor_work_guard.hpp:202:70,
       >     inlined from 'std::pair<boost::asio::executor_work_guard<boost::asio::io_context::basic_executor_type<std::allocator<void>, 0>, void, void>, boost::asio::executor_work_guard<boost::asio::io_context::basic_executor_type<std::allocator<void>, 0>, void, void> >::~pair()' at /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/bits/stl_pair.h:284:12,
       >     inlined from 'virtual ceph::async::detail::CompletionImpl<boost::asio::io_context::basic_executor_type<std::allocator<void>, 0>, Objecter::CB_Command_Map_Latest, void, boost::system::error_code, long unsigned int, long unsigned int>::~CompletionImpl()' at /build/ceph-19.2.0/src/common/async/completion.h:166:7,
       >     inlined from 'constexpr void std::destroy_at(_Tp*) [with _Tp = ceph::async::detail::CompletionImpl<boost::asio::io_context::basic_executor_type<allocator<void>, 0>, Objecter::CB_Command_Map_Latest, void, boost::system::error_code, long unsigned int, long unsigned int>]' at /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/bits/stl_construct.h:88:18,
       >     inlined from 'static constexpr void std::allocator_traits<std::allocator<_Up> >::destroy(allocator_type&, _Up*) [with _Up = ceph::async::detail::CompletionImpl<boost::asio::io_context::basic_executor_type<std::allocator<void>, 0>, Objecter::CB_Command_Map_Latest, void, boost::system::error_code, long unsigned int, long unsigned int>; _Tp = ceph::async::detail::CompletionImpl<boost::asio::io_context::basic_executor_type<std::allocator<void>, 0>, Objecter::CB_Command_Map_Latest, void, boost::system::error_code, long unsigned int, long unsigned int>]' at /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/bits/alloc_traits.h:593:19,
       >     inlined from 'void ceph::async::detail::CompletionImpl<Executor1, Handler, T, Args>::destroy() [with Executor1 = boost::asio::io_context::basic_executor_type<std::allocator<void>, 0>; Handler = Objecter::CB_Command_Map_Latest; T = void; Args = {boost::system::error_code, long unsigned int, long unsigned int}]' at /build/ceph-19.2.0/src/common/async/completion.h:225:27,
       >     inlined from 'static void ceph::async::detail::CompletionImpl<Executor1, Handler, T, Args>::operator delete(void*) [with Executor1 = boost::asio::io_context::basic_executor_type<std::allocator<void>, 0>; Handler = Objecter::CB_Command_Map_Latest; T = void; Args = {boost::system::error_code, long unsigned int, long unsigned int}]' at /build/ceph-19.2.0/src/common/async/completion.h:248:45,
       >     inlined from 'virtual ceph::async::detail::CompletionImpl<boost::asio::io_context::basic_executor_type<std::allocator<void>, 0>, Objecter::CB_Command_Map_Latest, void, boost::system::error_code, long unsigned int, long unsigned int>::~CompletionImpl()' at /build/ceph-19.2.0/src/common/async/completion.h:166:7:
       > include/boost/asio/io_context.hpp:936:42: warning: '((const boost::asio::io_context::basic_executor_type<std::allocator<void>, 4>*)this)[5].boost::asio::io_context::basic_executor_type<std::allocator<void>, 4>::target_' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
       > [ 35%] Built target common-objs
       > make: *** [Makefile:146: all] Error 2
       For full logs, run 'nix log /nix/store/lmnvsg49akzmvwj417zgm7gk5qnzs458-ceph-19.2.0.drv'.
error: 1 dependencies of derivation '/nix/store/gv031aifdnzjy59lkm1c36bnw72s1zym-samba-4.20.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/04hi4anj3bdgiwprib2nli02pvn1s9yf-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wjb9kpa13zlyfaqysx55zm90h2pqzb8i-nixos-system-biggieNixOS-25.05.20250123.0aa4755.drv' failed to build

```
also as a `samba` dep. Just wondering if there is anything I should/can do, thanks.
