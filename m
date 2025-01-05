From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadical: fix darwin
Date: Sun, 05 Jan 2025 22:49:57 +0000
Message-ID: <371275.c2571777257@nixpkgs.nixlore.dev>
In-Reply-To: <371275@nixpkgs.nixlore.dev>
References: <371275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371275#issuecomment-2571777257
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- cbmc

  :white_check_mark: 4 packages built:

- bitwuzla
- cadical
- cadical.dev
- cadical.lib

`cbmc` does not build due to some missing includes on clang-19.
```
In file included from /tmp/nix-build-cbmc-6.4.0.drv-0/source/src/util/unicode.cpp:9:
In file included from /tmp/nix-build-cbmc-6.4.0.drv-0/source/src/util/unicode.h:13:
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/string:820:42: error: implicit instantiation of undefined templ
ate 'std::char_traits<unsigned int>'
  820 |   static_assert(is_same<_CharT, typename traits_type::char_type>::value,
      |                                          ^
/tmp/nix-build-cbmc-6.4.0.drv-0/source/src/util/unicode.cpp:141:19: note: in instantiation of template class 'std::basic_string<unsigned int
>' requested here
  141 |   result.reserve(s.size()); // at least that long
      |                   ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/__fwd/string.h:23:29: note: template is declared here
   23 | struct _LIBCPP_TEMPLATE_VIS char_traits;
```
Though I don't think it actually requires cadical as a build input, since it builds it from source:
- https://github.com/NixOS/nixpkgs/blob/cc5c0b20589672011e7dc031634996a1d6766c70/pkgs/by-name/cb/cbmc/0002-Do-not-download-sources-in-cmake.patch#L31
- https://github.com/NixOS/nixpkgs/blob/cc5c0b20589672011e7dc031634996a1d6766c70/pkgs/by-name/cb/cbmc/package.nix#L50

Removing `cadical` on x86_64-linux works fine. Though this should be tackled separately.
