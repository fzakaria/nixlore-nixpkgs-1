From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {edencommon,fb303,fbthrift,fizz,folly,mvfst,wangle,watchman}: 2024.01.22.00 -> 2024.03.11.00
Date: Wed, 13 Mar 2024 21:49:02 +0000
Message-ID: <295662.c1995922332@nixpkgs.nixlore.dev>
In-Reply-To: <295662@nixpkgs.nixlore.dev>
References: <295662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295662#issuecomment-1995922332
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 12 x86_64, `folly` fails to build:
```
In file included from /tmp/nix-build-folly-2024.03.11.00.drv-0/source/folly/logging/example/lib.cpp:17:
In file included from /tmp/nix-build-folly-2024.03.11.00.drv-0/source/folly/logging/example/lib.h:21:
In file included from /tmp/nix-build-folly-2024.03.11.00.drv-0/source/folly/logging/xlog.h:26:
In file included from /tmp/nix-build-folly-2024.03.11.00.drv-0/source/folly/logging/LoggerDB.h:29:
In file included from /tmp/nix-build-folly-2024.03.11.00.drv-0/source/folly/detail/StaticSingletonManager.h:27:
In file included from /tmp/nix-build-folly-2024.03.11.00.drv-0/source/folly/lang/Thunk.h:22:
/tmp/nix-build-folly-2024.03.11.00.drv-0/source/folly/lang/New.h:66:12: error: no matching function for call to object of type 'const conditional_t<false, op_del_builtin_fn_, op_del_library_fn_>' (aka 'const folly::detail::op_del_library_fn_')
    return op_del_<Usual>(p, a...);
           ^~~~~~~~~~~~~~
/tmp/nix-build-folly-2024.03.11.00.drv-0/source/folly/lang/New.h:119:20: note: in instantiation of function template specialization 'folly::detail::do_op_del_sized_<false, std::align_val_t>' requested here
    return detail::do_op_del_sized_<detail::cpp_aligned_new_>(p, s, a);
                   ^
/tmp/nix-build-folly-2024.03.11.00.drv-0/source/folly/lang/New.h:52:1: note: candidate template ignored: substitution failure [with A = <void *const &, const std::align_val_t &>]
FOLLY_CREATE_QUAL_INVOKER(op_del_library_fn_, ::operator delete);
^
/tmp/nix-build-folly-2024.03.11.00.drv-0/source/folly/functional/Invoke.h:515:58: note: expanded from macro 'FOLLY_CREATE_QUAL_INVOKER'
    [[maybe_unused]] FOLLY_ERASE_HACK_GCC constexpr auto operator()(A&&... a) \
```
