From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Sat, 09 Dec 2023 22:58:34 +0000
Message-ID: <262152.c1848773305@nixpkgs.nixlore.dev>
In-Reply-To: <262152@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#issuecomment-1848773305
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report, I will rebase and try to fix. Any idea what the fix could be though ? I have access to a Darwin builder, but not much knowledge.

Le 9 décembre 2023 12:25:29 GMT+01:00, Dmitry Ivankov ***@***.***> a écrit :
>If merged with latest master it starts to fail on darwin like so
>`x86_64-darwin`:
>```
>...
>ld: warning: dylib (/nix/store/x4s0wi6d2z38wa0jb4yf769sl1c0c50z-libcxx-16.0.6/lib/libc++.dylib) was built for newer macOS version (10.12) than being linked (10.11)
>Undefined symbols for architecture x86_64:
>  "vtable for std::out_of_range", referenced from:
>      std::out_of_range::out_of_range[abi:v160006](char const*) in libijar_cc_binary_main.lo(classfile.o)
>  NOTE: a missing vtable usually means the first non-inline virtual member function has no definition.
>  "___cxa_end_catch", referenced from:
>      std::__1::basic_stringbuf<char, std::__1::char_traits<char>, std::__1::allocator<char>>::overflow(int) in libijar_cc_binary_main.lo(classfile.o)
>      std::__1::basic_ostream<char, std::__1::char_traits<char>>& std::__1::__put_character_sequence[abi:v160006]<char, std::__1::char_traits<char>>(std::__1::basic_ostream<char, std::__1::char_traits<char>>&, char const*, unsigned long) in libijar_cc_binary_main.lo(classfile.o)
>...
>```
>`aarch64-darwin`:
>```
>...
>Undefined symbols for architecture arm64:
>  "vtable for std::out_of_range", referenced from:
>      std::out_of_range::out_of_range[abi:v160006](char const*) in libijar_cc_binary_main.lo(classfile.o)
>  NOTE: a missing vtable usually means the first non-inline virtual member function has no definition.
>  "___cxa_end_catch", referenced from:
>      std::__1::basic_stringbuf<char, std::__1::char_traits<char>, std::__1::allocator<char>>::overflow(int) in libijar_cc_binary_main.lo(classfile.o)
>      std::__1::basic_ostream<char, std::__1::char_traits<char>>& std::__1::__put_character_sequence[abi:v160006]<char, std::__1::char_traits<char>>(std::__1::basic_ostream<char, std::__1::char_traits<char>>&, char const*, unsigned long) in libijar_cc_binary_main.lo(classfile.o)
>  "typeinfo for std::bad_array_new_length", referenced from:
>      std::__throw_bad_array_new_length[abi:v160006]() in libijar_cc_binary_main.lo(classfile.o)
>...
>```
>
>--
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/262152#issuecomment-1848380021
>You are receiving this because you were assigned.
>
>Message ID: ***@***.***>
