From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Fix cross for most versions
Date: Wed, 06 Nov 2024 05:18:58 +0000
Message-ID: <353952.rc1830402222@nixpkgs.nixlore.dev>
In-Reply-To: <353952.patch.fc465864227e@nixpkgs.nixlore.dev>
References: <353952@nixpkgs.nixlore.dev> <353952.patch.fc465864227e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353952#discussion_r1830402222
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix

`jdk8` cross fails with
```
/build/source/hotspot/src/share/vm/adlc/dict2.cpp: In function 'int hashstr(const void*)':
/build/source/hotspot/src/share/vm/adlc/dict2.cpp:286:17: error: ISO C++17 does not allow 'register' storage class specifier [-Werror=register]
  286 |   register char c, k = 0;
      |                 ^
/build/source/hotspot/src/share/vm/adlc/dict2.cpp:286:20: error: ISO C++17 does not allow 'register' storage class specifier [-Werror=register]
  286 |   register char c, k = 0;
      |                    ^
/build/source/hotspot/src/share/vm/adlc/dict2.cpp:287:16: error: ISO C++17 does not allow 'register' storage class specifier [-Werror=register]
  287 |   register int sum = 0;
      |                ^~~
/build/source/hotspot/src/share/vm/adlc/dict2.cpp:288:24: error: ISO C++17 does not allow 'register' storage class specifier [-Werror=register]
  288 |   register const char *s = (const char *)t;
      |                        ^
/build/source/hotspot/src/share/vm/adlc/main.cpp: In function 'int main(int, char**)':
/build/source/hotspot/src/share/vm/adlc/main.cpp:61:20: error: ISO C++17 does not allow 'register' storage class specifier [-Werror=register]
   61 |     register char *s = argv[i]; // Get option/filename
      |                    ^
/build/source/hotspot/src/share/vm/adlc/arena.cpp: In member function 'size_t Arena::used() const':
/build/source/hotspot/src/share/vm/adlc/arena.cpp:82:19: error: ISO C++17 does not allow 'register' storage class specifier [-Werror=register]
   82 |   register Chunk *k = _first;
      |                   ^
/build/source/hotspot/src/share/vm/adlc/arena.cpp: In member function 'void* Arena::grow(size_t)':
/build/source/hotspot/src/share/vm/adlc/arena.cpp:96:19: error: ISO C++17 does not allow 'register' storage class specifier [-Werror=register]
   96 |   register Chunk *k = _chunk;   // Get filled-up chunk address
      |                   ^
/build/source/hotspot/src/share/vm/adlc/adlparse.cpp: In member function 'char* ADLParser::get_ident_common(bool)':
/build/source/hotspot/src/share/vm/adlc/adlparse.cpp:4567:17: error: ISO C++17 does not allow 'register' storage class specifier [-Werror=register]
 4567 |   register char c;
      |                 ^
/build/source/hotspot/src/share/vm/adlc/adlparse.cpp: In member function 'int ADLParser::get_int()':
/build/source/hotspot/src/share/vm/adlc/adlparse.cpp:4765:17: error: ISO C++17 does not allow 'register' storage class specifier [-Werror=register]
 4765 |   register char c;
      |                 ^
Done with /build/source/hotspot/src/share/vm/adlc/filebuff.cpp
```
