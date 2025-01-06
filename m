From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadical: fix darwin
Date: Mon, 06 Jan 2025 00:31:54 +0000
Message-ID: <371275.c2571816860@nixpkgs.nixlore.dev>
In-Reply-To: <371275@nixpkgs.nixlore.dev>
References: <371275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371275#issuecomment-2571816860
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> `cbmc` does not build due to some missing includes on clang-19.
>
> ```
> In file included from /tmp/nix-build-cbmc-6.4.0.drv-0/source/src/util/unicode.cpp:9:
> In file included from /tmp/nix-build-cbmc-6.4.0.drv-0/source/src/util/unicode.h:13:
> /nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/string:820:42: error: implicit instantiation of undefined templ
> ate 'std::char_traits<unsigned int>'
>   820 |   static_assert(is_same<_CharT, typename traits_type::char_type>::value,
>       |                                          ^
> /tmp/nix-build-cbmc-6.4.0.drv-0/source/src/util/unicode.cpp:141:19: note: in instantiation of template class 'std::basic_string<unsigned int
> >' requested here
>   141 |   result.reserve(s.size()); // at least that long
>       |                   ^
> /nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/__fwd/string.h:23:29: note: template is declared here
>    23 | struct _LIBCPP_TEMPLATE_VIS char_traits;
> ```
that is the `char_traits` issue that is due to  clang-19 / libcxx-19 removing the template.
https://libcxx.llvm.org/ReleaseNotes/19.html#deprecations-and-removals
> The base template for std::char_traits has been removed in LLVM 19. If you are using std::char_traits with types other than char, wchar_t, char8_t, char16_t, char32_t or a custom character type for which you specialized std::char_traits, your code will stop working. The Standard does not mandate that a base template is provided, and such a base template is bound to be incorrect for some types, which could currently cause unexpected behavior while going undetected.

so that is a bug that can be reported to cbmc.
