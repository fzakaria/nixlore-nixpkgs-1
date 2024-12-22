From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4cxx: 1.2.0 -> 1.5.0
Date: Sun, 22 Dec 2024 20:44:55 +0000
Message-ID: <362344.c2558593298@nixpkgs.nixlore.dev>
In-Reply-To: <362344@nixpkgs.nixlore.dev>
References: <362344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362344#issuecomment-2558593298
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error on x86_64-darwin:
```
       > /nix/store/wfm6r4db6dzcg7ryiwgmyn3b2hl21bkz-libcxx-16.0.6-dev/include/c++/v1/__memory/unique_ptr.h:686:26: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
       > /nix/store/wfm6r4db6dzcg7ryiwgmyn3b2hl21bkz-libcxx-16.0.6-dev/include/c++/v1/__memory/unique_ptr.h:65:5: error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.13 or newer
       >     delete __ptr;
       >     ^
       > /nix/store/wfm6r4db6dzcg7ryiwgmyn3b2hl21bkz-libcxx-16.0.6-dev/include/c++/v1/__memory/unique_ptr.h:297:7: note: in instantiation of member function 'std::default_delete<log4cxx::AsyncAppender::AsyncAppenderPriv>::operator()' requested here
       >       __ptr_.second()(__tmp);
       >       ^
       > /nix/store/wfm6r4db6dzcg7ryiwgmyn3b2hl21bkz-libcxx-16.0.6-dev/include/c++/v1/__memory/unique_ptr.h:263:75: note: in instantiation of member function 'std::unique_ptr<log4cxx::AsyncAppender::AsyncAppenderPriv>::reset' requested here
       >   _LIBCPP_INLINE_VISIBILITY _LIBCPP_CONSTEXPR_SINCE_CXX23 ~unique_ptr() { reset(); }
       >                                                                           ^
       > /tmp/nix-build-log4cxx-1.3.1.drv-0/apache-log4cxx-1.3.1/src/main/cpp/asyncappender.cpp:239:21: note: in instantiation of member function 'std::unique_ptr<log4cxx::AsyncAppender::AsyncAppenderPriv>::~unique_ptr' requested here
       >         : AppenderSkeleton(std::make_unique<AsyncAppenderPriv>())
       >                            ^
       > /nix/store/wfm6r4db6dzcg7ryiwgmyn3b2hl21bkz-libcxx-16.0.6-dev/include/c++/v1/__memory/unique_ptr.h:65:5: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
       >     delete __ptr;
       >     ^
       > [ 11%] Building CXX object src/main/cpp/CMakeFiles/log4cxx.dir/class.cpp.o
       > 4 errors generated.
       > [ 12%] Building CXX object src/main/cpp/CMakeFiles/log4cxx.dir/classnamepatternconverter.cpp.o
       > [ 13%] Building CXX object src/main/cpp/CMakeFiles/log4cxx.dir/classregistration.cpp.o
       > make[2]: *** [src/main/cpp/CMakeFiles/log4cxx.dir/build.make:146: src/main/cpp/CMakeFiles/log4cxx.dir/asyncappender.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > [ 13%] Building CXX object src/main/cpp/CMakeFiles/log4cxx.dir/colorstartpatternconverter.cpp.o
       > make[1]: *** [CMakeFiles/Makefile2:208: src/main/cpp/CMakeFiles/log4cxx.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
```
