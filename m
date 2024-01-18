From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Thu, 18 Jan 2024 20:04:42 +0000
Message-ID: <281027.c1899128557@nixpkgs.nixlore.dev>
In-Reply-To: <281027@nixpkgs.nixlore.dev>
References: <281027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281027#issuecomment-1899128557
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems related to https://tracker.ceph.com/issues/61975.

That turned out not to be the issue.

---

The actual error:

https://cache.nixos.org/log/4i14y3ylpmagn2jfzi598ghw9fw2dza4-ceph-18.2.0.drv
```
/root/src/ceph/src/osd/SnapMapper.cc:331:0:   required from here
/nix/store/yc2pfwzxcxc6zadvfx76vfbpdg70m3xj-fmt-8.1.1-dev/include/fmt/ranges.h:490: error: call of overloaded ‘format_to(fmt::v8::appender&, const char [9], uint32_t&)’ is ambiguous
  490 |           out = format_to(out, "\\x{:02x}", escape.cp);
```
In colour so that one can actually make sense of C++ error messages:

![image](https://github.com/NixOS/nixpkgs/assets/399535/92af78d1-b980-49f9-9c8c-a2ea273cfbd4)

One potential problem here: `fmt-8.1.1-dev`

This is because of `all-packages.nix` having:
```
  inherit (callPackages ../tools/filesystems/ceph {
    lua = lua5_4;
    fmt = fmt_8;
  })
    ceph
    ceph-client;
```
* Switching to `fmt_9`: **Builds**
* Removing `fmt = ` entirely (which swiches to `fmt_10`): **Fails** on new `fmt` related errors (see below)
* Removing `fmt = ` and `lua =`: **Fails** because Ceph requires lua >= 5.3 and nixpkgs's default is still 5.2:
  * CMake says `Could NOT find Lua (missing: LUA_INCLUDE_DIR) (Required is at least version
  "5.3")`

Build failure with `fmt_10`:
```
In file included from /nix/store/sgslg7d6dyr7962pc5dq6wl5g9p48bv2-fmt-10.1.1-dev/include/fmt/format.h:49,
                 from /build/ceph-18.2.0/src/msg/msg_types.h:21,
                 from /build/ceph-18.2.0/src/common/entity_name.h:22,
                 from /build/ceph-18.2.0/src/auth/Auth.h:19,
                 from /build/ceph-18.2.0/src/msg/async/crypto_onwire.h:22,
                 from /build/ceph-18.2.0/src/msg/async/frames_v2.h:6,
                 from /build/ceph-18.2.0/src/msg/async/frames_v2.cc:15:
/nix/store/sgslg7d6dyr7962pc5dq6wl5g9p48bv2-fmt-10.1.1-dev/include/fmt/core.h: In instantiation of 'constexpr decltype (ctx.begin()) fmt::v10::detail::parse_format_specs(ParseContext&) [with T = ceph_le<unsigned int>; ParseContext = compile_parse_context<char>; decltype (ctx.begin()) = const char*]':
/nix/store/sgslg7d6dyr7962pc5dq6wl5g9p48bv2-fmt-10.1.1-dev/include/fmt/core.h:2639:0:   required from here
/build/ceph-18.2.0/src/msg/async/frames_v2.cc:308:0:   in 'constexpr' expansion of 'fmt::v10::basic_format_string<char, unsigned int&, const ceph_le<unsigned int>&>("bad preamble crc calculated={} expected={}")'
/nix/store/sgslg7d6dyr7962pc5dq6wl5g9p48bv2-fmt-10.1.1-dev/include/fmt/core.h:2740:0:   in 'constexpr' expansion of 'fmt::v10::detail::parse_format_string<true, char, format_string_checker<char, unsigned int, ceph_le<unsigned int> > >(((fmt::v10::basic_format_string<char, unsigned int&, const ceph_le<unsigned int>&>*)this)->fmt::v10::basic_format_string<char, unsigned int&, const ceph_le<unsigned int>&>::str_, fmt::v10::detail::format_string_checker<char, unsigned int, ceph_le<unsigned int> >(fmt::v10::basic_string_view<char>(((const char*)s))))'
/nix/store/sgslg7d6dyr7962pc5dq6wl5g9p48bv2-fmt-10.1.1-dev/include/fmt/core.h:2523:0:   in 'constexpr' expansion of 'fmt::v10::detail::parse_replacement_field<char, format_string_checker<char, unsigned int, ceph_le<unsigned int> >&>(p, end, (* & handler))'
/nix/store/sgslg7d6dyr7962pc5dq6wl5g9p48bv2-fmt-10.1.1-dev/include/fmt/core.h:2457:0:   in 'constexpr' expansion of '(& handler)->fmt::v10::detail::format_string_checker<char, unsigned int, ceph_le<unsigned int> >::on_replacement_field((& handler)->fmt::v10::detail::format_string_checker<char, unsigned int, ceph_le<unsigned int> >::on_arg_id(), begin)'
/nix/store/sgslg7d6dyr7962pc5dq6wl5g9p48bv2-fmt-10.1.1-dev/include/fmt/core.h:2632:0:   in 'constexpr' expansion of '((fmt::v10::detail::format_string_checker<char, unsigned int, ceph_le<unsigned int> >*)this)->fmt::v10::detail::format_string_checker<char, unsigned int, ceph_le<unsigned int> >::on_format_specs(id, begin, begin)'
/nix/store/sgslg7d6dyr7962pc5dq6wl5g9p48bv2-fmt-10.1.1-dev/include/fmt/core.h:2548: error: 'fmt::v10::detail::type_is_unformattable_for<ceph_le<unsigned int>, char> _' has incomplete type
 2548 |     type_is_unformattable_for<T, char_type> _;
      | 
[ 11%] Linking CXX shared library ../../lib/libcls_hello.so
[ 11%] Building C object src/common/CMakeFiles/parse_secret_objs.dir/secret.c.o
[ 11%] Built target parse_secret_objs
[ 11%] Building C object src/tracing/CMakeFiles/osd_tp.dir/oprequest.c.o
[ 11%] Built target cls_hello
[ 11%] Building C object src/tracing/CMakeFiles/rados_tp.dir/librados.c.o
[ 11%] Building C object src/tracing/CMakeFiles/osd_tp.dir/osd.c.o
[ 12%] Building CXX object src/common/options/CMakeFiles/common-options-objs.dir/rbd-mirror_options.cc.o
/nix/store/sgslg7d6dyr7962pc5dq6wl5g9p48bv2-fmt-10.1.1-dev/include/fmt/core.h: In instantiation of 'constexpr fmt::v10::detail::value<Context> fmt::v10::detail::make_arg(T&) [with bool PACKED = true; Context = fmt::v10::basic_format_context<fmt::v10::appender, char>; T = const ceph_le<unsigned int>; typename std::enable_if<PACKED, int>::type <anonymous> = 0]':
/nix/store/sgslg7d6dyr7962pc5dq6wl5g9p48bv2-fmt-10.1.1-dev/include/fmt/core.h:1808:0:   required from 'constexpr fmt::v10::format_arg_store<Context, Args>::format_arg_store(T& ...) [with T = {unsigned int, const ceph_le<unsigned int>}; Context = fmt::v10::basic_format_context<fmt::v10::appender, char>; Args = {unsigned int, ceph_le<unsigned int>}]'
/nix/store/sgslg7d6dyr7962pc5dq6wl5g9p48bv2-fmt-10.1.1-dev/include/fmt/core.h:1826:0:   required from 'constexpr fmt::v10::format_arg_store<Context, typename std::remove_cv<typename std::remove_reference<_Args>::type>::type ...> fmt::v10::make_format_args(T& ...) [with Context = basic_format_context<appender, char>; T = {unsigned int, const ceph_le<unsigned int>}]'
/nix/store/sgslg7d6dyr7962pc5dq6wl5g9p48bv2-fmt-10.1.1-dev/include/fmt/core.h:2788:0:   required from 'std::string fmt::v10::format(format_string<T ...>, T&& ...) [with T = {unsigned int&, const ceph_le<unsigned int>&}; std::string = std::__cxx11::basic_string<char>; format_string<T ...> = basic_format_string<char, unsigned int&, const ceph_le<unsigned int>&>]'
/build/ceph-18.2.0/src/msg/async/frames_v2.cc:308:0:   required from here
/nix/store/sgslg7d6dyr7962pc5dq6wl5g9p48bv2-fmt-10.1.1-dev/include/fmt/core.h:1576: error: 'fmt::v10::detail::type_is_unformattable_for<const ceph_le<unsigned int>, char> _' has incomplete type
 1576 |     type_is_unformattable_for<T, typename Context::char_type> _;
      | 
/nix/store/sgslg7d6dyr7962pc5dq6wl5g9p48bv2-fmt-10.1.1-dev/include/fmt/core.h:1580: error: static assertion failed: Cannot format an argument. To make type T formattable provide a formatter<T> specialization: https://fmt.dev/latest/api.html#udt
 1580 |       formattable,
      | 
/nix/store/sgslg7d6dyr7962pc5dq6wl5g9p48bv2-fmt-10.1.1-dev/include/fmt/core.h:1580: note: 'formattable' evaluates to false
make[2]: *** [src/msg/CMakeFiles/common-msg-objs.dir/build.make:314: src/msg/CMakeFiles/common-msg-objs.dir/async/frames_v2.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
```
I noticed Arch [has patches for `fmt` 10](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=ceph&id=1aaec63d1fb688055d8b22ce50f1508a3fe6d3b7#n100).

But we can just use `fmt_9` to fix the build.
