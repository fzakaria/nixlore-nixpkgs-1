From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wlcs,mir_2_15: Fix GCC 14 compat
Date: Thu, 26 Dec 2024 22:40:29 +0000
Message-ID: <368425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368425
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wlcs:

- Fetch upstream patch to partially fix GCC 14 compat
- Force `-O2` to fix issue with `std::function` in tests
  I do not pretend to even comprehend what's going on there, so I'll just attach the full error and state that enforcing `-O0` - `-O2` makes the issue go away, and forcing `-O3` makes it re-appear. Maybe a regression in GCC?

  Welcome to C++ hell
```
[ 39%] Building CXX object CMakeFiles/wlcs.asan.dir/tests/xdg_popup.cpp.o
In file included from /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/functional:59,
                 from /nix/store/jjk5d24nfk0z87cg78cv5mzy2yj5z2fa-gtest-1.15.2-dev/include/gtest/gtest-matchers.h:43,
                 from /nix/store/jjk5d24nfk0z87cg78cv5mzy2yj5z2fa-gtest-1.15.2-dev/include/gtest/internal/gtest-death-test-internal.h:47,
                 from /nix/store/jjk5d24nfk0z87cg78cv5mzy2yj5z2fa-gtest-1.15.2-dev/include/gtest/gtest-death-test.h:43,
                 from /nix/store/jjk5d24nfk0z87cg78cv5mzy2yj5z2fa-gtest-1.15.2-dev/include/gtest/gtest.h:64,
                 from /build/source/include/in_process_server.h:26,
                 from /build/source/tests/xdg_popup.cpp:29:
In constructor 'std::function<_Res(_ArgTypes ...)>::function(std::function<_Res(_ArgTypes ...)>&&) [with _Res = std::pair<int, int>; _ArgTypes = {int, int}]',
    inlined from 'constexpr void std::_Construct(_Tp*, _Args&& ...) [with _Tp = function<pair<int, int>(int, int)>; _Args = {function<pair<int, int>(int, int)>}]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/stl_construct.h:119:7,
    inlined from 'constexpr void std::_Optional_payload_base<_Tp>::_M_construct(_Args&& ...) [with _Args = {std::function<std::pair<int, int>(int, int)>}; _Tp = std::function<std::pair<int, int>(int, int)>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:274:19,
    inlined from 'constexpr std::_Optional_payload_base<_Tp>::_Optional_payload_base(bool, std::_Optional_payload_base<_Tp>&&) [with _Tp = std::function<std::pair<int, int>(int, int)>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:151:22,
    inlined from 'constexpr std::_Optional_payload_base<_Tp>::_Optional_payload_base(bool, std::_Optional_payload_base<_Tp>&&) [with _Tp = std::function<std::pair<int, int>(int, int)>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:147:7,
    inlined from 'constexpr std::_Optional_payload<std::function<std::pair<int, int>(int, int)>, true, false, false>::_Optional_payload(bool, std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >&&) [inherited from std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:395:42,
    inlined from 'constexpr std::_Optional_payload<std::function<std::pair<int, int>(int, int)>, false, false, false>::_Optional_payload(bool, std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >&&) [inherited from std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:429:57,
    inlined from 'constexpr std::_Optional_base<_Tp, <anonymous>, <anonymous> >::_Optional_base(std::_Optional_base<_Tp, <anonymous>, <anonymous> >&&) [with _Tp = std::function<std::pair<int, int>(int, int)>; bool <anonymous> = false; bool <anonymous> = false]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:542:9,
    inlined from 'constexpr std::optional<std::function<std::pair<int, int>(int, int)> >::optional(std::optional<std::function<std::pair<int, int>(int, int)> >&&)' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:703:11,
    inlined from 'constexpr {anonymous}::PositionerTestParams::PositionerTestParams({anonymous}::PositionerTestParams&&)' at /build/source/tests/xdg_popup.cpp:132:8,
    inlined from 'testing::internal::ValueArray<T ...> testing::Values(T ...) [with T = {{anonymous}::PositionerTestParams}]' at /nix/store/jjk5d24nfk0z87cg78cv5mzy2yj5z2fa-gtest-1.15.2-dev/include/gtest/gtest-param-test.h:336:20,
    inlined from 'std::string gtest_DefaultXdgPopupPositionerTest_EvalGenerateName_(const testing::TestParamInfo<{anonymous}::PositionerTestParams>&)' at /build/source/tests/xdg_popup.cpp:733:1:
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/std_function.h:405:42: error: '*(std::function<std::pair<int, int>(int, int)>*)((char*)&<unnamed> + offsetof(<unnamed>::PositionerTestParams, <unnamed>::PositionerTestParams::parent_position_func.std::optional<std::function<std::pair<int, int>(int, int)> >::<unnamed>.std::_Optional_base<std::function<std::pair<int, int>(int, int)>, false, false>::<unnamed>)).std::function<std::pair<int, int>(int, int)>::_M_invoker' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Werror=maybe-uninitialized8;;]
  405 |       : _Function_base(), _M_invoker(__x._M_invoker)
      |                                      ~~~~^~~~~~~~~~
In file included from /nix/store/jjk5d24nfk0z87cg78cv5mzy2yj5z2fa-gtest-1.15.2-dev/include/gtest/gtest.h:67:
/build/source/tests/xdg_popup.cpp: In function 'std::string gtest_DefaultXdgPopupPositionerTest_EvalGenerateName_(const testing::TestParamInfo<{anonymous}::PositionerTestParams>&)':
/build/source/tests/xdg_popup.cpp:737:136: note: '<anonymous>' declared here
  737 |         PositionerTestParams{"default values", (window_width - popup_width) / 2, (window_height - popup_height) / 2, PositionerParams()}
      |                                                                                                                                        ^
In member function 'bool std::_Function_base::_M_empty() const',
    inlined from 'std::function<_Res(_ArgTypes ...)>::operator bool() const [with _Res = std::pair<int, int>; _ArgTypes = {int, int}]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/std_function.h:574:25,
    inlined from 'std::function<_Res(_ArgTypes ...)>::function(std::function<_Res(_ArgTypes ...)>&&) [with _Res = std::pair<int, int>; _ArgTypes = {int, int}]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/std_function.h:407:6,
    inlined from 'constexpr void std::_Construct(_Tp*, _Args&& ...) [with _Tp = function<pair<int, int>(int, int)>; _Args = {function<pair<int, int>(int, int)>}]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/stl_construct.h:119:7,
    inlined from 'constexpr void std::_Optional_payload_base<_Tp>::_M_construct(_Args&& ...) [with _Args = {std::function<std::pair<int, int>(int, int)>}; _Tp = std::function<std::pair<int, int>(int, int)>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:274:19,
    inlined from 'constexpr std::_Optional_payload_base<_Tp>::_Optional_payload_base(bool, std::_Optional_payload_base<_Tp>&&) [with _Tp = std::function<std::pair<int, int>(int, int)>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:151:22,
    inlined from 'constexpr std::_Optional_payload_base<_Tp>::_Optional_payload_base(bool, std::_Optional_payload_base<_Tp>&&) [with _Tp = std::function<std::pair<int, int>(int, int)>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:147:7,
    inlined from 'constexpr std::_Optional_payload<std::function<std::pair<int, int>(int, int)>, true, false, false>::_Optional_payload(bool, std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >&&) [inherited from std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:395:42,
    inlined from 'constexpr std::_Optional_payload<std::function<std::pair<int, int>(int, int)>, false, false, false>::_Optional_payload(bool, std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >&&) [inherited from std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:429:57,
    inlined from 'constexpr std::_Optional_base<_Tp, <anonymous>, <anonymous> >::_Optional_base(std::_Optional_base<_Tp, <anonymous>, <anonymous> >&&) [with _Tp = std::function<std::pair<int, int>(int, int)>; bool <anonymous> = false; bool <anonymous> = false]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:542:9,
    inlined from 'constexpr std::optional<std::function<std::pair<int, int>(int, int)> >::optional(std::optional<std::function<std::pair<int, int>(int, int)> >&&)' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:703:11,
    inlined from 'constexpr {anonymous}::PositionerTestParams::PositionerTestParams({anonymous}::PositionerTestParams&&)' at /build/source/tests/xdg_popup.cpp:132:8,
    inlined from 'testing::internal::ValueArray<T ...> testing::Values(T ...) [with T = {{anonymous}::PositionerTestParams}]' at /nix/store/jjk5d24nfk0z87cg78cv5mzy2yj5z2fa-gtest-1.15.2-dev/include/gtest/gtest-param-test.h:336:20,
    inlined from 'std::string gtest_DefaultXdgPopupPositionerTest_EvalGenerateName_(const testing::TestParamInfo<{anonymous}::PositionerTestParams>&)' at /build/source/tests/xdg_popup.cpp:733:1:
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/std_function.h:247:37: error: '*(const std::_Function_base*)((char*)&<unnamed> + offsetof(<unnamed>::PositionerTestParams, <unnamed>::PositionerTestParams::parent_position_func.std::optional<std::function<std::pair<int, int>(int, int)> >::<unnamed>.std::_Optional_base<std::function<std::pair<int, int>(int, int)>, false, false>::<unnamed>)).std::_Function_base::_M_manager' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Werror=maybe-uninitialized8;;]
  247 |     bool _M_empty() const { return !_M_manager; }
      |                                     ^~~~~~~~~~
/build/source/tests/xdg_popup.cpp: In function 'std::string gtest_DefaultXdgPopupPositionerTest_EvalGenerateName_(const testing::TestParamInfo<{anonymous}::PositionerTestParams>&)':
/build/source/tests/xdg_popup.cpp:737:136: note: '<anonymous>' declared here
  737 |         PositionerTestParams{"default values", (window_width - popup_width) / 2, (window_height - popup_height) / 2, PositionerParams()}
      |                                                                                                                                        ^
In constructor 'std::function<_Res(_ArgTypes ...)>::function(std::function<_Res(_ArgTypes ...)>&&) [with _Res = std::pair<int, int>; _ArgTypes = {int, int}]',
    inlined from 'constexpr void std::_Construct(_Tp*, _Args&& ...) [with _Tp = function<pair<int, int>(int, int)>; _Args = {function<pair<int, int>(int, int)>}]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/stl_construct.h:119:7,
    inlined from 'constexpr void std::_Optional_payload_base<_Tp>::_M_construct(_Args&& ...) [with _Args = {std::function<std::pair<int, int>(int, int)>}; _Tp = std::function<std::pair<int, int>(int, int)>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:274:19,
    inlined from 'constexpr std::_Optional_payload_base<_Tp>::_Optional_payload_base(bool, std::_Optional_payload_base<_Tp>&&) [with _Tp = std::function<std::pair<int, int>(int, int)>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:151:22,
    inlined from 'constexpr std::_Optional_payload_base<_Tp>::_Optional_payload_base(bool, std::_Optional_payload_base<_Tp>&&) [with _Tp = std::function<std::pair<int, int>(int, int)>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:147:7,
    inlined from 'constexpr std::_Optional_payload<std::function<std::pair<int, int>(int, int)>, true, false, false>::_Optional_payload(bool, std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >&&) [inherited from std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:395:42,
    inlined from 'constexpr std::_Optional_payload<std::function<std::pair<int, int>(int, int)>, false, false, false>::_Optional_payload(bool, std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >&&) [inherited from std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:429:57,
    inlined from 'constexpr std::_Optional_base<_Tp, <anonymous>, <anonymous> >::_Optional_base(std::_Optional_base<_Tp, <anonymous>, <anonymous> >&&) [with _Tp = std::function<std::pair<int, int>(int, int)>; bool <anonymous> = false; bool <anonymous> = false]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:542:9,
    inlined from 'constexpr std::optional<std::function<std::pair<int, int>(int, int)> >::optional(std::optional<std::function<std::pair<int, int>(int, int)> >&&)' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:703:11,
    inlined from 'constexpr {anonymous}::PositionerTestParams::PositionerTestParams({anonymous}::PositionerTestParams&&)' at /build/source/tests/xdg_popup.cpp:132:8,
    inlined from 'testing::internal::ValueArray<T ...> testing::Values(T ...) [with T = {{anonymous}::PositionerTestParams}]' at /nix/store/jjk5d24nfk0z87cg78cv5mzy2yj5z2fa-gtest-1.15.2-dev/include/gtest/gtest-param-test.h:336:20,
    inlined from 'std::string gtest_DefaultXdgPopupPositionerTest_EvalGenerateName_(const testing::TestParamInfo<{anonymous}::PositionerTestParams>&)' at /build/source/tests/xdg_popup.cpp:733:1:
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/std_function.h:409:13: error: '*(const std::_Any_data*)((char*)&<unnamed> + offsetof(<unnamed>::PositionerTestParams, <unnamed>::PositionerTestParams::parent_position_func.std::optional<std::function<std::pair<int, int>(int, int)> >::<unnamed>.std::_Optional_base<std::function<std::pair<int, int>(int, int)>, false, false>::<unnamed>))' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Werror=maybe-uninitialized8;;]
  409 |             _M_functor = __x._M_functor;
      |             ^~~~~~~~~~
/build/source/tests/xdg_popup.cpp: In function 'std::string gtest_DefaultXdgPopupPositionerTest_EvalGenerateName_(const testing::TestParamInfo<{anonymous}::PositionerTestParams>&)':
/build/source/tests/xdg_popup.cpp:737:136: note: '<anonymous>' declared here
  737 |         PositionerTestParams{"default values", (window_width - popup_width) / 2, (window_height - popup_height) / 2, PositionerParams()}
      |                                                                                                                                        ^
In constructor 'std::function<_Res(_ArgTypes ...)>::function(std::function<_Res(_ArgTypes ...)>&&) [with _Res = std::pair<int, int>; _ArgTypes = {int, int}]',
    inlined from 'constexpr void std::_Construct(_Tp*, _Args&& ...) [with _Tp = function<pair<int, int>(int, int)>; _Args = {function<pair<int, int>(int, int)>}]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/stl_construct.h:119:7,
    inlined from 'constexpr void std::_Optional_payload_base<_Tp>::_M_construct(_Args&& ...) [with _Args = {std::function<std::pair<int, int>(int, int)>}; _Tp = std::function<std::pair<int, int>(int, int)>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:274:19,
    inlined from 'constexpr std::_Optional_payload_base<_Tp>::_Optional_payload_base(bool, std::_Optional_payload_base<_Tp>&&) [with _Tp = std::function<std::pair<int, int>(int, int)>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:151:22,
    inlined from 'constexpr std::_Optional_payload_base<_Tp>::_Optional_payload_base(bool, std::_Optional_payload_base<_Tp>&&) [with _Tp = std::function<std::pair<int, int>(int, int)>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:147:7,
    inlined from 'constexpr std::_Optional_payload<std::function<std::pair<int, int>(int, int)>, true, false, false>::_Optional_payload(bool, std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >&&) [inherited from std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:395:42,
    inlined from 'constexpr std::_Optional_payload<std::function<std::pair<int, int>(int, int)>, false, false, false>::_Optional_payload(bool, std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >&&) [inherited from std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:429:57,
    inlined from 'constexpr std::_Optional_base<_Tp, <anonymous>, <anonymous> >::_Optional_base(std::_Optional_base<_Tp, <anonymous>, <anonymous> >&&) [with _Tp = std::function<std::pair<int, int>(int, int)>; bool <anonymous> = false; bool <anonymous> = false]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:542:9,
    inlined from 'constexpr std::optional<std::function<std::pair<int, int>(int, int)> >::optional(std::optional<std::function<std::pair<int, int>(int, int)> >&&)' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:703:11,
    inlined from 'constexpr {anonymous}::PositionerTestParams::PositionerTestParams({anonymous}::PositionerTestParams&&)' at /build/source/tests/xdg_popup.cpp:132:8,
    inlined from 'testing::internal::ValueArray<T ...> testing::Values(T ...) [with T = {{anonymous}::PositionerTestParams}]' at /nix/store/jjk5d24nfk0z87cg78cv5mzy2yj5z2fa-gtest-1.15.2-dev/include/gtest/gtest-param-test.h:336:20,
    inlined from 'testing::internal::ParamGenerator<{anonymous}::PositionerTestParams> gtest_DefaultXdgPopupPositionerTest_EvalGenerator_()' at /build/source/tests/xdg_popup.cpp:733:1:
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/std_function.h:405:42: error: '*(std::function<std::pair<int, int>(int, int)>*)((char*)&<unnamed> + offsetof(<unnamed>::PositionerTestParams, <unnamed>::PositionerTestParams::parent_position_func.std::optional<std::function<std::pair<int, int>(int, int)> >::<unnamed>.std::_Optional_base<std::function<std::pair<int, int>(int, int)>, false, false>::<unnamed>)).std::function<std::pair<int, int>(int, int)>::_M_invoker' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Werror=maybe-uninitialized8;;]
  405 |       : _Function_base(), _M_invoker(__x._M_invoker)
      |                                      ~~~~^~~~~~~~~~
/build/source/tests/xdg_popup.cpp: In function 'testing::internal::ParamGenerator<{anonymous}::PositionerTestParams> gtest_DefaultXdgPopupPositionerTest_EvalGenerator_()':
/build/source/tests/xdg_popup.cpp:737:136: note: '<anonymous>' declared here
  737 |         PositionerTestParams{"default values", (window_width - popup_width) / 2, (window_height - popup_height) / 2, PositionerParams()}
      |                                                                                                                                        ^
In member function 'bool std::_Function_base::_M_empty() const',
    inlined from 'std::function<_Res(_ArgTypes ...)>::operator bool() const [with _Res = std::pair<int, int>; _ArgTypes = {int, int}]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/std_function.h:574:25,
    inlined from 'std::function<_Res(_ArgTypes ...)>::function(std::function<_Res(_ArgTypes ...)>&&) [with _Res = std::pair<int, int>; _ArgTypes = {int, int}]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/std_function.h:407:6,
    inlined from 'constexpr void std::_Construct(_Tp*, _Args&& ...) [with _Tp = function<pair<int, int>(int, int)>; _Args = {function<pair<int, int>(int, int)>}]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/stl_construct.h:119:7,
    inlined from 'constexpr void std::_Optional_payload_base<_Tp>::_M_construct(_Args&& ...) [with _Args = {std::function<std::pair<int, int>(int, int)>}; _Tp = std::function<std::pair<int, int>(int, int)>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:274:19,
    inlined from 'constexpr std::_Optional_payload_base<_Tp>::_Optional_payload_base(bool, std::_Optional_payload_base<_Tp>&&) [with _Tp = std::function<std::pair<int, int>(int, int)>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:151:22,
    inlined from 'constexpr std::_Optional_payload_base<_Tp>::_Optional_payload_base(bool, std::_Optional_payload_base<_Tp>&&) [with _Tp = std::function<std::pair<int, int>(int, int)>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:147:7,
    inlined from 'constexpr std::_Optional_payload<std::function<std::pair<int, int>(int, int)>, true, false, false>::_Optional_payload(bool, std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >&&) [inherited from std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:395:42,
    inlined from 'constexpr std::_Optional_payload<std::function<std::pair<int, int>(int, int)>, false, false, false>::_Optional_payload(bool, std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >&&) [inherited from std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:429:57,
    inlined from 'constexpr std::_Optional_base<_Tp, <anonymous>, <anonymous> >::_Optional_base(std::_Optional_base<_Tp, <anonymous>, <anonymous> >&&) [with _Tp = std::function<std::pair<int, int>(int, int)>; bool <anonymous> = false; bool <anonymous> = false]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:542:9,
    inlined from 'constexpr std::optional<std::function<std::pair<int, int>(int, int)> >::optional(std::optional<std::function<std::pair<int, int>(int, int)> >&&)' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:703:11,
    inlined from 'constexpr {anonymous}::PositionerTestParams::PositionerTestParams({anonymous}::PositionerTestParams&&)' at /build/source/tests/xdg_popup.cpp:132:8,
    inlined from 'testing::internal::ValueArray<T ...> testing::Values(T ...) [with T = {{anonymous}::PositionerTestParams}]' at /nix/store/jjk5d24nfk0z87cg78cv5mzy2yj5z2fa-gtest-1.15.2-dev/include/gtest/gtest-param-test.h:336:20,
    inlined from 'testing::internal::ParamGenerator<{anonymous}::PositionerTestParams> gtest_DefaultXdgPopupPositionerTest_EvalGenerator_()' at /build/source/tests/xdg_popup.cpp:733:1:
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/std_function.h:247:37: error: '*(const std::_Function_base*)((char*)&<unnamed> + offsetof(<unnamed>::PositionerTestParams, <unnamed>::PositionerTestParams::parent_position_func.std::optional<std::function<std::pair<int, int>(int, int)> >::<unnamed>.std::_Optional_base<std::function<std::pair<int, int>(int, int)>, false, false>::<unnamed>)).std::_Function_base::_M_manager' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Werror=maybe-uninitialized8;;]
  247 |     bool _M_empty() const { return !_M_manager; }
      |                                     ^~~~~~~~~~
/build/source/tests/xdg_popup.cpp: In function 'testing::internal::ParamGenerator<{anonymous}::PositionerTestParams> gtest_DefaultXdgPopupPositionerTest_EvalGenerator_()':
/build/source/tests/xdg_popup.cpp:737:136: note: '<anonymous>' declared here
  737 |         PositionerTestParams{"default values", (window_width - popup_width) / 2, (window_height - popup_height) / 2, PositionerParams()}
      |                                                                                                                                        ^
In constructor 'std::function<_Res(_ArgTypes ...)>::function(std::function<_Res(_ArgTypes ...)>&&) [with _Res = std::pair<int, int>; _ArgTypes = {int, int}]',
    inlined from 'constexpr void std::_Construct(_Tp*, _Args&& ...) [with _Tp = function<pair<int, int>(int, int)>; _Args = {function<pair<int, int>(int, int)>}]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/stl_construct.h:119:7,
    inlined from 'constexpr void std::_Optional_payload_base<_Tp>::_M_construct(_Args&& ...) [with _Args = {std::function<std::pair<int, int>(int, int)>}; _Tp = std::function<std::pair<int, int>(int, int)>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:274:19,
    inlined from 'constexpr std::_Optional_payload_base<_Tp>::_Optional_payload_base(bool, std::_Optional_payload_base<_Tp>&&) [with _Tp = std::function<std::pair<int, int>(int, int)>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:151:22,
    inlined from 'constexpr std::_Optional_payload_base<_Tp>::_Optional_payload_base(bool, std::_Optional_payload_base<_Tp>&&) [with _Tp = std::function<std::pair<int, int>(int, int)>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:147:7,
    inlined from 'constexpr std::_Optional_payload<std::function<std::pair<int, int>(int, int)>, true, false, false>::_Optional_payload(bool, std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >&&) [inherited from std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:395:42,
    inlined from 'constexpr std::_Optional_payload<std::function<std::pair<int, int>(int, int)>, false, false, false>::_Optional_payload(bool, std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >&&) [inherited from std::_Optional_payload_base<std::function<std::pair<int, int>(int, int)> >]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:429:57,
    inlined from 'constexpr std::_Optional_base<_Tp, <anonymous>, <anonymous> >::_Optional_base(std::_Optional_base<_Tp, <anonymous>, <anonymous> >&&) [with _Tp = std::function<std::pair<int, int>(int, int)>; bool <anonymous> = false; bool <anonymous> = false]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:542:9,
    inlined from 'constexpr std::optional<std::function<std::pair<int, int>(int, int)> >::optional(std::optional<std::function<std::pair<int, int>(int, int)> >&&)' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/optional:703:11,
    inlined from 'constexpr {anonymous}::PositionerTestParams::PositionerTestParams({anonymous}::PositionerTestParams&&)' at /build/source/tests/xdg_popup.cpp:132:8,
    inlined from 'testing::internal::ValueArray<T ...> testing::Values(T ...) [with T = {{anonymous}::PositionerTestParams}]' at /nix/store/jjk5d24nfk0z87cg78cv5mzy2yj5z2fa-gtest-1.15.2-dev/include/gtest/gtest-param-test.h:336:20,
    inlined from 'testing::internal::ParamGenerator<{anonymous}::PositionerTestParams> gtest_DefaultXdgPopupPositionerTest_EvalGenerator_()' at /build/source/tests/xdg_popup.cpp:733:1:
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/std_function.h:409:13: error: '*(const std::_Any_data*)((char*)&<unnamed> + offsetof(<unnamed>::PositionerTestParams, <unnamed>::PositionerTestParams::parent_position_func.std::optional<std::function<std::pair<int, int>(int, int)> >::<unnamed>.std::_Optional_base<std::function<std::pair<int, int>(int, int)>, false, false>::<unnamed>))' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Werror=maybe-uninitialized8;;]
  409 |             _M_functor = __x._M_functor;
      |             ^~~~~~~~~~
/build/source/tests/xdg_popup.cpp: In function 'testing::internal::ParamGenerator<{anonymous}::PositionerTestParams> gtest_DefaultXdgPopupPositionerTest_EvalGenerator_()':
/build/source/tests/xdg_popup.cpp:737:136: note: '<anonymous>' declared here
  737 |         PositionerTestParams{"default values", (window_width - popup_width) / 2, (window_height - popup_height) / 2, PositionerParams()}
      |                                                                                                                                        ^
cc1plus: all warnings being treated as errors
make[2]: *** [CMakeFiles/wlcs.asan.dir/build.make:868: CMakeFiles/wlcs.asan.dir/tests/xdg_popup.cpp.o] Error 1
```
mir_2_15:

- Backport multiple upstream changes to fix GCC 14 compat

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/368425
base-commit: 581fd657d599875b110b113a07a3af93cd5e3e08
