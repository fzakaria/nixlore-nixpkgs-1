From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: gcc13 -> gcc14 (again)
Date: Thu, 21 Nov 2024 22:43:25 +0000
Message-ID: <356812.c2492507680@nixpkgs.nixlore.dev>
In-Reply-To: <356812@nixpkgs.nixlore.dev>
References: <356812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356812#issuecomment-2492507680
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting a build failure on libsForQt5.kcoreaddons, but it looks like the error is actually in the c++ implementation provided by gcc:
```
In file included from /nix/store/m6dp9bprckv06z6lha0q8glzi8gbfrzz-gcc-14-20241116/include/c++/14-20241116/string_view:904,
                 from /nix/store/m6dp9bprckv06z6lha0q8glzi8gbfrzz-gcc-14-20241116/include/c++/14-20241116/bits/basic_string.h:47,
                 from /nix/store/m6dp9bprckv06z6lha0q8glzi8gbfrzz-gcc-14-20241116/include/c++/14-20241116/string:54,
                 from /nix/store/xs5bzsmd96jkjqb4h6fjrvbzwaagx1ik-qtbase-5.15.15-dev/include/QtCore/qbytearray.h:52,
                 from /nix/store/xs5bzsmd96jkjqb4h6fjrvbzwaagx1ik-qtbase-5.15.15-dev/include/QtCore/qstring.h:50,
                 from /nix/store/xs5bzsmd96jkjqb4h6fjrvbzwaagx1ik-qtbase-5.15.15-dev/include/QtCore/qobject.h:47,
                 from /nix/store/xs5bzsmd96jkjqb4h6fjrvbzwaagx1ik-qtbase-5.15.15-dev/include/QtCore/QObject:1,
                 from /build/kcoreaddons-5.116.0/src/lib/jobs/kjob.h:14,
                 from /build/kcoreaddons-5.116.0/src/lib/jobs/kcompositejob.h:13,
                 from /build/kcoreaddons-5.116.0/src/lib/jobs/kcompositejob.cpp:9:
/nix/store/m6dp9bprckv06z6lha0q8glzi8gbfrzz-gcc-14-20241116/include/c++/14-20241116/bits/string_view.tcc: In member function 'constexpr std::basic_string_view<_CharT, _Traits>::size_type std::basic_string_view<_CharT, _Traits>::rfind(_CharT, size>
/nix/store/m6dp9bprckv06z6lha0q8glzi8gbfrzz-gcc-14-20241116/include/c++/14-20241116/bits/string_view.tcc:119:7: error: '__glibcxx_enable_shared_from_this' was not declared in this scope
  119 |       size_type __size = this->_M_len;
      |       ^~~~~~~~~
/nix/store/m6dp9bprckv06z6lha0q8glzi8gbfrzz-gcc-14-20241116/include/c++/14-20241116/bits/string_view.tcc:120:11: error: '__size' was not declared in this scope; did you mean 'size'?
  120 |       if (__size > 0)
      |           ^~~~~~
      |           size
```
Do you agree?
