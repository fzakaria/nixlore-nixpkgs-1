From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ktx-tools: init at 4.3.2
Date: Sat, 06 Apr 2024 15:03:51 +0000
Message-ID: <267009.c2041112810@nixpkgs.nixlore.dev>
In-Reply-To: <267009@nixpkgs.nixlore.dev>
References: <267009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267009#issuecomment-2041112810
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this package doesn't build on Linux. You can find the build log in the CI at the bottom of the PR:
```
FAILED: tools/imageio/CMakeFiles/imageio.dir/jpg.imageio/jpginput.cc.o 
/nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/g++ -DKTX_FEATURE_KTX1 -DKTX_FEATURE_KTX2 -DKTX_FEATURE_WRITE -I/build/source/tools/imageio/. -I/build/source/lib/astc-encoder/Source -I/build/source/utils -I/build/source/lib/basisu -I/build/source/lib/dfdutils -I/build/source/other_include -I/build/source/other_projects/fmt/include -O2 -g -DNDEBUG -std=gnu++17 -fvisibility=hidden -Wall -Wextra -Werror -O3 -MD -MT tools/imageio/CMakeFiles/imageio.dir/jpg.imageio/jpginput.cc.o -MF tools/imageio/CMakeFiles/imageio.dir/jpg.imageio/jpginput.cc.o.d -o tools/imageio/CMakeFiles/imageio.dir/jpg.imageio/jpginput.cc.o -c /build/source/tools/imageio/jpg.imageio/jpginput.cc
In file included from /build/source/other_projects/fmt/include/fmt/format.h:48,
                 from /build/source/tools/imageio/./imageio.h:41,
                 from /build/source/tools/imageio/jpg.imageio/jpginput.cc:29:
/build/source/other_projects/fmt/include/fmt/core.h: In instantiation of 'constexpr fmt::v9::detail::value<Context> fmt::v9::detail::make_value(T&&) [with Context = fmt::v9::basic_format_context<fmt::v9::appender, char>; T = jpgd::jpgd_status&]':
/build/source/other_projects/fmt/include/fmt/core.h:1777:29:   required from 'constexpr fmt::v9::detail::value<Context> fmt::v9::detail::make_arg(T&&) [with bool IS_PACKED = true; Context = fmt::v9::basic_format_context<fmt::v9::appender, char>; type <anonymous> = fmt::v9::detail::type::custom_type; T = jpgd::jpgd_status&; typename std::enable_if<IS_PACKED, int>::type <anonymous> = 0]'
/build/source/other_projects/fmt/include/fmt/core.h:1901:77:   required from 'constexpr fmt::v9::format_arg_store<Context, Args>::format_arg_store(T&& ...) [with T = {jpgd::jpgd_status&}; Context = fmt::v9::basic_format_context<fmt::v9::appender, char>; Args = {jpgd::jpgd_status}]'
/build/source/other_projects/fmt/include/fmt/core.h:1918:31:   required from 'constexpr fmt::v9::format_arg_store<Context, typename std::remove_cv<typename std::remove_reference<Args>::type>::type ...> fmt::v9::make_format_args(Args&& ...) [with Context = basic_format_context<appender, char>; Args = {jpgd::jpgd_status&}]'
/build/source/other_projects/fmt/include/fmt/core.h:3206:44:   required from 'std::string fmt::v9::format(format_string<T ...>, T&& ...) [with T = {jpgd::jpgd_status&}; std::string = std::__cxx11::basic_string<char>; format_string<T ...> = basic_format_string<char, jpgd::jpgd_status&>]'
/build/source/tools/imageio/jpg.imageio/jpginput.cc:205:28:   required from here
/build/source/other_projects/fmt/include/fmt/core.h:1735:15: error: possibly dangling reference to a temporary [-Werror=dangling-reference]
 1735 |   const auto& arg = arg_mapper<Context>().map(FMT_FORWARD(val));
      |               ^~~
/build/source/other_projects/fmt/include/fmt/core.h:1735:46: note: the temporary was destroyed at the end of the full expression 'fmt::v9::detail::arg_mapper<fmt::v9::basic_format_context<fmt::v9::appender, char> >().fmt::v9::detail::arg_mapper<fmt::v9::basic_format_context<fmt::v9::appender, char> >::map<jpgd::jpgd_status&>((* & * & val))'
 1735 |   const auto& arg = arg_mapper<Context>().map(FMT_FORWARD(val));
      |                     ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~
cc1plus: all warnings being treated as errors
```
Does the upstream have anything to say about this? Do we need `NIX_CFLAGS_COMPILE = "-Wno-error=dangling-reference"`?
