From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel-launcher: init at 7.8.0
Date: Wed, 19 Jun 2024 21:20:29 +0000
Message-ID: <321115.c2179470023@nixpkgs.nixlore.dev>
In-Reply-To: <321115@nixpkgs.nixlore.dev>
References: <321115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321115#issuecomment-2179470023
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 321115` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- parallel-launcher

Log

In file included from /nix/store/mhmq1fci2kw6jp6qjv9hnryx147d8zpr-libcxx-16.0.6-dev/include/c++/v1/__memory/shared_ptr.h:23:
/nix/store/mhmq1fci2kw6jp6qjv9hnryx147d8zpr-libcxx-16.0.6-dev/include/c++/v1/__memory/allocator.h:93:5: error: static assertion failed due to requirement '!is_volatile<volatile bool>::value': std::allocator does not support volatile types
    static_assert(!is_volatile<_Tp>::value, "std::allocator does not support volatile types");
    ^             ~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/mhmq1fci2kw6jp6qjv9hnryx147d8zpr-libcxx-16.0.6-dev/include/c++/v1/__memory/shared_ptr.h:501:80: note: in instantiation of template class 'std::allocator<volatile bool>' requested here
        __cntrl_ = new _CntrlBlk(__p, __shared_ptr_default_delete<_Tp, _Yp>(), _AllocT());
                                                                               ^
./src/core/async.hpp:15:13: note: in instantiation of function template specialization 'std::shared_ptr<volatile bool>::shared_ptr<volatile bool, void>' requested here
                m_value = std::shared_ptr<volatile bool>( new volatile bool( false ) );
                          ^
1 error generated.
make: *** [Makefile:2131: build/release/obj/src/main.o] Error 1
In file included from src/core/migration.cpp:13:
In file included from ./src/polyfill/file.hpp:4:
In file included from /nix/store/mhmq1fci2kw6jp6qjv9hnryx147d8zpr-libcxx-16.0.6-dev/include/c++/v1/fstream:199:
In file included from /nix/store/mhmq1fci2kw6jp6qjv9hnryx147d8zpr-libcxx-16.0.6-dev/include/c++/v1/filesystem:435:
In file included from /nix/store/mhmq1fci2kw6jp6qjv9hnryx147d8zpr-libcxx-16.0.6-dev/include/c++/v1/__filesystem/directory_entry.h:20:
In file included from /nix/store/mhmq1fci2kw6jp6qjv9hnryx147d8zpr-libcxx-16.0.6-dev/include/c++/v1/__filesystem/filesystem_error.h:15:
/nix/store/mhmq1fci2kw6jp6qjv9hnryx147d8zpr-libcxx-16.0.6-dev/include/c++/v1/__filesystem/path.h:856:39: error: class member cannot be redeclared
  _LIBCPP_HIDE_FROM_ABI _VSTD::string u8string() const { return __pn_; }
                                      ^
./src/core/filesystem.hpp:6:18: note: expanded from macro 'u8string'
#define u8string string
                 ^
/nix/store/mhmq1fci2kw6jp6qjv9hnryx147d8zpr-libcxx-16.0.6-dev/include/c++/v1/__filesystem/path.h:852:39: note: previous definition is here
  _LIBCPP_HIDE_FROM_ABI _VSTD::string string() const { return __pn_; }
                                      ^
In file included from src/core/migration.cpp:15:
In file included from ./src/db/sqlite.hpp:9:
In file included from ./src/core/rom.hpp:8:
In file included from ./src/core/settings.hpp:7:
./src/core/json.hpp:57:14: warning: implicit conversion from 'type' (aka 'long long') to 'double' changes value from 9223372036854775807 to 9223372036854775808 [-Wimplicit-const-int-float-conversion]
                                value <= std::numeric_limits`::max()
                                      ~~ ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
./src/core/json.hpp:219:95: note: in instantiation of function template specialization 'JsonInternals::fits<long long, double>' requested here
                        if( maybeDouble != nullptr && *maybeDouble == std::trunc( *maybeDouble ) && JsonInternals::fits<T>( *maybeDouble ) ) {
                                                                                                                   ^
./src/core/json.hpp:97:10: note: in instantiation of function template specialization 'Json::tryGet<long long>' requested here
                return tryGet<T>().value_or( defaultValue );
                       ^
src/core/migration.cpp:117:47: note: in instantiation of function template specialization 'Json::getOrDefault<long long>' requested here
        const int64 lastPlayed = json["last_played"].getOrDefault<int64>( 0 );
                                                     ^
1 warning and 1 error generated.
make: *** [Makefile:2346: build/release/obj/src/core/migration.o] Error 1
