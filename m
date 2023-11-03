From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 3.3.3 -> 3.4.0
Date: Fri, 03 Nov 2023 14:08:17 +0000
Message-ID: <265222.c1792503554@nixpkgs.nixlore.dev>
In-Reply-To: <265222@nixpkgs.nixlore.dev>
References: <265222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265222#issuecomment-1792503554
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

full exit bt:
```
Thread 1 "..audacity-wrap" received signal SIGABRT, Aborted.
0x00007ffff51c4d7c in __pthread_kill_implementation ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
(gdb) bt
#0  0x00007ffff51c4d7c in __pthread_kill_implementation ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#1  0x00007ffff51759c6 in raise ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#2  0x00007ffff515e8fa in abort ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#3  0x00007ffff515f767 in __libc_message.cold ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#4  0x00007ffff51cea45 in malloc_printerr ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#5  0x00007ffff51d097c in _int_free_merge_chunk ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#6  0x00007ffff51d0c79 in _int_free ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#7  0x00007ffff51d3323 in free ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#8  0x00000000009348cf in std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> >::~basic_string (this=0x14fa980, __in_chrg=<optimized out>)
    at /nix/store/0b9bsznqs6pdg42dxcwvrlmarjn2p6a1-gcc-12.3.0/include/c++/12.3.0/bits/basic_string.h:802
#9  wxString::~wxString (this=0x14fa980, __in_chrg=<optimized out>)
    at /nix/store/dpb22dp3k7w8p9yph0k3gwmxcc1y2gxh-wxwidgets-3.2.3/include/wx-3.2/wx/string.h:301
#10 0x0000000000954113 in AudacityFileConfig::~AudacityFileConfig (this=0x14fa720, 
    __in_chrg=<optimized out>) at /build/source/src/AudacityFileConfig.cpp:80
#11 0x0000000000954127 in AudacityFileConfig::~AudacityFileConfig (this=0x14fa720, 
    __in_chrg=<optimized out>) at /build/source/src/AudacityFileConfig.cpp:80
#12 0x0000000000953eaa in std::default_delete<AudacityFileConfig>::operator() (__ptr=<optimized out>, 
    this=<optimized out>)
    at /nix/store/0b9bsznqs6pdg42dxcwvrlmarjn2p6a1-gcc-12.3.0/include/c++/12.3.0/bits/unique_ptr.h:95
#13 std::_Sp_counted_deleter<AudacityFileConfig*, std::default_delete<AudacityFileConfig>, std::allocator<void>, (__gnu_cxx::_Lock_policy)2>::_M_dispose (this=<optimized out>)
    at /nix/store/0b9bsznqs6pdg42dxcwvrlmarjn2p6a1-gcc-12.3.0/include/c++/12.3.0/bits/shared_ptr_base.h:527
#14 0x0000000000928733 in std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release (this=0x15a8030)
    at /nix/store/0b9bsznqs6pdg42dxcwvrlmarjn2p6a1-gcc-12.3.0/include/c++/12.3.0/bits/shared_ptr_base.h:346
#15 0x0000000000952262 in std::__shared_count<(__gnu_cxx::_Lock_policy)2>::~__shared_count (
    this=<optimized out>, __in_chrg=<optimized out>)
    at /nix/store/0b9bsznqs6pdg42dxcwvrlmarjn2p6a1-gcc-12.3.0/include/c++/12.3.0/bits/shared_ptr_base.h:1071
#16 std::__shared_ptr<wxConfigBase, (__gnu_cxx::_Lock_policy)2>::~__shared_ptr (this=<optimized out>, 
    __in_chrg=<optimized out>)
    at /nix/store/0b9bsznqs6pdg42dxcwvrlmarjn2p6a1-gcc-12.3.0/include/c++/12.3.0/bits/shared_ptr_base.h:1524
#17 std::shared_ptr<wxConfigBase>::~shared_ptr (this=<optimized out>, __in_chrg=<optimized out>)
    at /nix/store/0b9bsznqs6pdg42dxcwvrlmarjn2p6a1-gcc-12.3.0/include/c++/12.3.0/bits/shared_ptr.h:175
#18 0x00007ffff5177fa5 in __run_exit_handlers ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#19 0x00007ffff51780de in exit ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#20 0x00007ffff515ffd5 in __libc_start_call_main ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#21 0x00007ffff5160089 in __libc_start_main_impl ()
   from /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/lib/libc.so.6
#22 0x0000000000927b05 in _start ()
(gdb) 
```
