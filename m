From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linking issue with clang++
Date: Mon, 06 Jan 2025 20:04:33 +0000
Message-ID: <371540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371540
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I'm unable to build my project with clang++ and cmake. I've tested it on a different machine and I think it's due to an issue with clang++ within NixOS.
```
cmake -DCMAKE_EXPORT_COMPILE_COMMANDS=1 -DFMT_MODULE=ON -G Ninja .. && ninja
-- The CXX compiler identification is Clang 19.1.5
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/7n3jxvbwd76sd5052prwzqnyrk7xhnr3-clang-wrapper-19.1.5/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- {fmt} version: 11.1.1
-- Build type: 
-- Performing Test HAS_NULLPTR_WARNING
-- Performing Test HAS_NULLPTR_WARNING - Success
-- Configuring done (0.5s)
-- Generating done (0.0s)
-- Build files have been written to: /tmp/spllog/build
[20/20] Linking CXX executable SplLog_Sample.bin
FAILED: SplLog_Sample.bin 
: && /nix/store/7n3jxvbwd76sd5052prwzqnyrk7xhnr3-clang-wrapper-19.1.5/bin/clang++ -Wall -Wextra -Wpedantic -Werror  CMakeFiles/SplLog_Sample.bin.dir/main.cpp.o -o SplLog_Sample.bin  libspllog.a  libspllog.configs.a  libspllog.constants.a  submodules/fmt/libfmt.a && :
/nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: CMakeFiles/SplLog_Sample.bin.dir/main.cpp.o: in function `fmt::v11::basic_memory_buffer@fmt<char, 500ul, fmt::v11::detail::allocator@fmt<char> >::grow(fmt::v11::detail::buffer@fmt<char>&, unsigned long)':
main.cpp:(.text._ZN3fmt3v11W3fmt19basic_memory_bufferIcLm500ENS0_6detailS1_9allocatorIcEEE4growERNS3_S1_6bufferIcEEm[_ZN3fmt3v11W3fmt19basic_memory_bufferIcLm500ENS0_6detailS1_9allocatorIcEEE4growERNS3_S1_6bufferIcEEm]+0x33): undefined reference to `memcpy.inline'
/nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: CMakeFiles/SplLog_Sample.bin.dir/main.cpp.o: in function `fmt::v11::detail::tm_writer@fmt<fmt::v11::basic_appender@fmt<char>, char, std::__1::chrono::duration<long long, std::__1::ratio<1l, 1000000l> > >::on_us_date()':
main.cpp:(.text._ZN3fmt3v116detailW3fmt9tm_writerINS0_S2_14basic_appenderIcEEcNSt3__16chrono8durationIxNS6_5ratioILl1ELl1000000EEEEEE10on_us_dateEv[_ZN3fmt3v116detailW3fmt9tm_writerINS0_S2_14basic_appenderIcEEcNSt3__16chrono8durationIxNS6_5ratioILl1ELl1000000EEEEEE10on_us_dateEv]+0x2d): undefined reference to `memcpy.inline'
/nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: CMakeFiles/SplLog_Sample.bin.dir/main.cpp.o: in function `fmt::v11::detail::tm_writer@fmt<fmt::v11::basic_appender@fmt<char>, char, std::__1::chrono::duration<long long, std::__1::ratio<1l, 1000000l> > >::on_iso_date()':
main.cpp:(.text._ZN3fmt3v116detailW3fmt9tm_writerINS0_S2_14basic_appenderIcEEcNSt3__16chrono8durationIxNS6_5ratioILl1ELl1000000EEEEEE11on_iso_dateEv[_ZN3fmt3v116detailW3fmt9tm_writerINS0_S2_14basic_appenderIcEEcNSt3__16chrono8durationIxNS6_5ratioILl1ELl1000000EEEEEE11on_iso_dateEv]+0x33): undefined reference to `memcpy.inline'
/nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: main.cpp:(.text._ZN3fmt3v116detailW3fmt9tm_writerINS0_S2_14basic_appenderIcEEcNSt3__16chrono8durationIxNS6_5ratioILl1ELl1000000EEEEEE11on_iso_dateEv[_ZN3fmt3v116detailW3fmt9tm_writerINS0_S2_14basic_appenderIcEEcNSt3__16chrono8durationIxNS6_5ratioILl1ELl1000000EEEEEE11on_iso_dateEv]+0x62): undefined reference to `memcpy.inline'
/nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: CMakeFiles/SplLog_Sample.bin.dir/main.cpp.o: in function `fmt::v11::detail::tm_writer@fmt<fmt::v11::basic_appender@fmt<char>, char, std::__1::chrono::duration<long long, std::__1::ratio<1l, 1000000l> > >::on_12_hour_time()':
main.cpp:(.text._ZN3fmt3v116detailW3fmt9tm_writerINS0_S2_14basic_appenderIcEEcNSt3__16chrono8durationIxNS6_5ratioILl1ELl1000000EEEEEE15on_12_hour_timeEv[_ZN3fmt3v116detailW3fmt9tm_writerINS0_S2_14basic_appenderIcEEcNSt3__16chrono8durationIxNS6_5ratioILl1ELl1000000EEEEEE15on_12_hour_timeEv]+0x44): undefined reference to `memcpy.inline'
/nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: CMakeFiles/SplLog_Sample.bin.dir/main.cpp.o:main.cpp:(.text._ZN3fmt3v116detailW3fmt17do_format_decimalIcmEEPT_S5_T0_i[_ZN3fmt3v116detailW3fmt17do_format_decimalIcmEEPT_S5_T0_i]+0x54): more undefined references to `memcpy.inline' follow
/nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: CMakeFiles/SplLog_Sample.bin.dir/main.cpp.o: in function `fmt::v11::basic_appender@fmt<char> fmt::v11::detail::write_escaped_cp@fmt<fmt::v11::basic_appender@fmt<char>, char>(fmt::v11::basic_appender@fmt<char>, fmt::v11::detail::find_escape_result@fmt<char> const&)':
main.cpp:(.text._ZN3fmt3v116detailW3fmt16write_escaped_cpINS0_S2_14basic_appenderIcEEcEET_S6_RKNS1_S2_18find_escape_resultIT0_EE[_ZN3fmt3v116detailW3fmt16write_escaped_cpINS0_S2_14basic_appenderIcEEcEET_S6_RKNS1_S2_18find_escape_resultIT0_EE]+0xf1): undefined reference to `memset.inline'
/nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: main.cpp:(.text._ZN3fmt3v116detailW3fmt16write_escaped_cpINS0_S2_14basic_appenderIcEEcEET_S6_RKNS1_S2_18find_escape_resultIT0_EE[_ZN3fmt3v116detailW3fmt16write_escaped_cpINS0_S2_14basic_appenderIcEEcEET_S6_RKNS1_S2_18find_escape_resultIT0_EE]+0x22d): undefined reference to `memset.inline'
/nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: main.cpp:(.text._ZN3fmt3v116detailW3fmt16write_escaped_cpINS0_S2_14basic_appenderIcEEcEET_S6_RKNS1_S2_18find_escape_resultIT0_EE[_ZN3fmt3v116detailW3fmt16write_escaped_cpINS0_S2_14basic_appenderIcEEcEET_S6_RKNS1_S2_18find_escape_resultIT0_EE]+0x334): undefined reference to `memset.inline'
/nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: CMakeFiles/SplLog_Sample.bin.dir/main.cpp.o: in function `fmt::v11::basic_appender@fmt<char> fmt::v11::detail::write_codepoint@fmt<8ul, char, fmt::v11::basic_appender@fmt<char> >(fmt::v11::basic_appender@fmt<char>, char, unsigned int)':
main.cpp:(.text._ZN3fmt3v116detailW3fmt15write_codepointILm8EcNS0_S2_14basic_appenderIcEEEET1_S6_cj[_ZN3fmt3v116detailW3fmt15write_codepointILm8EcNS0_S2_14basic_appenderIcEEEET1_S6_cj]+0x6d): undefined reference to `memset.inline'
/nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: CMakeFiles/SplLog_Sample.bin.dir/main.cpp.o: in function `fmt::v11::basic_appender@fmt<char> fmt::v11::detail::write@fmt<char, fmt::v11::basic_appender@fmt<char> >(fmt::v11::basic_appender@fmt<char>, char const*, fmt::v11::format_specs@fmt const&, fmt::v11::detail::locale_ref@fmt)':
main.cpp:(.text._ZN3fmt3v116detailW3fmt5writeIcNS0_S2_14basic_appenderIcEEEET0_S6_PKT_RKNS0_S2_12format_specsENS1_S2_10locale_refE[_ZN3fmt3v116detailW3fmt5writeIcNS0_S2_14basic_appenderIcEEEET0_S6_PKT_RKNS0_S2_12format_specsENS1_S2_10locale_refE]+0x28): undefined reference to `memcpy.inline'
/nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: CMakeFiles/SplLog_Sample.bin.dir/main.cpp.o: in function `fmt::v11::basic_appender@fmt<char> fmt::v11::detail::write_int@fmt<char, fmt::v11::basic_appender@fmt<char>, unsigned int>(fmt::v11::basic_appender@fmt<char>, fmt::v11::detail::write_int_arg@fmt<unsigned int>, fmt::v11::format_specs@fmt const&)':
main.cpp:(.text._ZN3fmt3v116detailW3fmt9write_intIcNS0_S2_14basic_appenderIcEEjEET0_S6_NS1_S2_13write_int_argIT1_EERKNS0_S2_12format_specsE[_ZN3fmt3v116detailW3fmt9write_intIcNS0_S2_14basic_appenderIcEEjEET0_S6_NS1_S2_13write_int_argIT1_EERKNS0_S2_12format_specsE]+0xa5): undefined reference to `memcpy.inline'
/nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: main.cpp:(.text._ZN3fmt3v116detailW3fmt9write_intIcNS0_S2_14basic_appenderIcEEjEET0_S6_NS1_S2_13write_int_argIT1_EERKNS0_S2_12format_specsE[_ZN3fmt3v116detailW3fmt9write_intIcNS0_S2_14basic_appenderIcEEjEET0_S6_NS1_S2_13write_int_argIT1_EERKNS0_S2_12format_specsE]+0xd1): undefined reference to `memcpy.inline'
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.
```
## Steps To Reproduce
Steps to replicate:
```
git clone git@gitlab.com:splcpp/spllog.git &&
cd spllog &&
git checkout bbcc9cb2fb767a167f2b001316d7b00a1ed847bc &&
git submodule init &&
git submodule update &&
nix-shell
```
After entering shell:
```
mkdir build &&
cd build &&
cmake -DCMAKE_EXPORT_COMPILE_COMMANDS=1 -DFMT_MODULE=ON -G Ninja .. && ninja
```
If anyone could help I would be very grateful, and also offer a small bounty :)

## Expected behavior

Successful build.

## Additional context

Works just fine on another machine running clang.

I've also tried using `lld` instead of `ld` and it has a similar result.

## Metadata
``` sh
nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05.20250102.6df2492`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/store/apfqvr9kddcl6fscjvb92p4xdrqzcwk0-source`
```
## Notify maintainers

@dtzWill
@Ericson2314
@lovek323
@alyssais
@RossComputerGuy
@rrbutani
@sternenseemann
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371540
