From: "hey2022" <hey2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libzim
Date: Mon, 24 Feb 2025 05:11:43 +0000
Message-ID: <384684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384684
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. build `pkgs.goldendict-ng`, which depends on libzim
2. `pkgs.libzim` fails to build

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/290639246

### Relevant log output
```console
[40/45] Compiling C++ object src/libzim.so.9.2.3.p/writer_xapianWorker.cpp.o
[41/45] Compiling C++ object src/libzim.so.9.2.3.p/search.cpp.o
[42/45] Compiling C++ object src/libzim.so.9.2.3.p/writer_xapianHandler.cpp.o
[43/45] Linking target src/libzim.so.9.2.3
FAILED: src/libzim.so.9.2.3 
g++  -o src/libzim.so.9.2.3 src/libzim.so.9.2.3.p/meson-generated_.._.._static_libzim-resources.cpp.o src/libzim.so.9.2.3.p/archive.cpp.o src/libzim.so.9.2.3.p/cluster.cpp.o src/libzim.so.9.2.3.p/buffer_reader.cpp.o src/libzim.so.9.2.3.p/dirent.cpp.o src/libzim.so.9.2.3.p/dirent_accessor.cpp.o src/libzim.so.9.2.3.p/entry.cpp.o src/libzim.so.9.2.3.p/envvalue.cpp.o src/libzim.so.9.2.3.p/fileheader.cpp.o src/libzim.so.9.2.3.p/fileimpl.cpp.o src/libzim.so.9.2.3.p/file_compound.cpp.o src/libzim.so.9.2.3.p/file_reader.cpp.o src/libzim.so.9.2.3.p/item.cpp.o src/libzim.so.9.2.3.p/blob.cpp.o src/libzim.so.9.2.3.p/buffer.cpp.o src/libzim.so.9.2.3.p/md5.c.o src/libzim.so.9.2.3.p/uuid.cpp.o src/libzim.so.9.2.3.p/tools.cpp.o src/libzim.so.9.2.3.p/compression.cpp.o src/libzim.so.9.2.3.p/istreamreader.cpp.o src/libzim.so.9.2.3.p/writer_contentProvider.cpp.o src/libzim.so.9.2.3.p/writer_creator.cpp.o src/libzim.so.9.2.3.p/writer_item.cpp.o src/libzim.so.9.2.3.p/writer_cluster.cpp.o src/libzim.so.9.2.3.p/writer_dirent.cpp.o src/libzim.so.9.2.3.p/writer_workers.cpp.o src/libzim.so.9.2.3.p/writer_clusterWorker.cpp.o src/libzim.so.9.2.3.p/writer_titleListingHandler.cpp.o src/libzim.so.9.2.3.p/writer_counterHandler.cpp.o src/libzim.so.9.2.3.p/suggestion.cpp.o src/libzim.so.9.2.3.p/suggestion_iterator.cpp.o src/libzim.so.9.2.3.p/version.cpp.o src/libzim.so.9.2.3.p/fs_unix.cpp.o src/libzim.so.9.2.3.p/search.cpp.o src/libzim.so.9.2.3.p/search_iterator.cpp.o src/libzim.so.9.2.3.p/xapian_htmlparse.cc.o src/libzim.so.9.2.3.p/xapian_myhtmlparse.cc.o src/libzim.so.9.2.3.p/writer_xapianIndexer.cpp.o src/libzim.so.9.2.3.p/writer_xapianWorker.cpp.o src/libzim.so.9.2.3.p/writer_xapianHandler.cpp.o -Wl,--as-needed -Wl,--no-undefined -shared -fPIC -Wl,-soname,libzim.so.9 -pthread -Wl,--start-group /nix/store/j3rkb3rqcss7gld04innkw8rxr29drpz-xz-5.6.4/lib/liblzma.so /nix/store/afrpj8g7i3hvvl1841apa6a7n3viv6pf-zstd-1.5.6/lib/libzstd.so /nix/store/lj6bh92x1w4fbkcm6cdjgdhblalfrnnw-xapian-1.4.27/lib/libxapian.so /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib/libicui18n.so -Wl,--end-group
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/tools.cpp.o: in function `zim::removeAccents(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)':
tools.cpp:(.text+0xf80): undefined reference to `ucnv_setDefaultName_76'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0xfb3): undefined reference to `icu_76::UnicodeString::UnicodeString(char const*)'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x1046): undefined reference to `icu_76::UnicodeString::toUTF8(icu_76::ByteSink&) const'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x1057): undefined reference to `icu_76::ByteSink::~ByteSink()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x105f): undefined reference to `icu_76::UnicodeString::~UnicodeString()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x10c6): undefined reference to `vtable for icu_76::UnicodeString'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x113e): undefined reference to `icu_76::UnicodeString::toUTF8(icu_76::ByteSink&) const'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x114f): undefined reference to `icu_76::ByteSink::~ByteSink()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x116c): undefined reference to `icu_76::UnicodeString::getChar32Limit(int) const'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x11a0): undefined reference to `icu_76::UnicodeString::doReplace(int, int, icu_76::UnicodeString const&, int, int)'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x11e4): undefined reference to `icu_76::UnicodeString::~UnicodeString()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x1200): undefined reference to `icu_76::UnicodeString::UnicodeString(char const*)'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x1242): undefined reference to `icu_76::UnicodeString::~UnicodeString()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/tools.cpp.o: in function `zim::setICUDataDirectory(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)':
tools.cpp:(.text+0xde4): undefined reference to `u_setDataDirectory_76'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/tools.cpp.o: in function `icu_76::StringByteSink<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >::~StringByteSink()':
tools.cpp:(.text._ZN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev[_ZN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED5Ev]+0xf): undefined reference to `icu_76::ByteSink::~ByteSink()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/tools.cpp.o: in function `icu_76::StringByteSink<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >::~StringByteSink()':
tools.cpp:(.text._ZN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev[_ZN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED5Ev]+0x13): undefined reference to `icu_76::ByteSink::~ByteSink()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text._ZN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev[_ZN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED5Ev]+0x1c): undefined reference to `icu_76::UMemory::operator delete(void*)'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/tools.cpp.o: in function `zim::removeAccents(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) [clone .cold]':
tools.cpp:(.text.unlikely+0x1cf): undefined reference to `icu_76::ByteSink::~ByteSink()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text.unlikely+0x1df): undefined reference to `icu_76::UnicodeString::~UnicodeString()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text.unlikely+0x202): undefined reference to `icu_76::UnicodeString::~UnicodeString()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text.unlikely+0x234): undefined reference to `icu_76::ByteSink::~ByteSink()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text.unlikely+0x23c): undefined reference to `icu_76::UnicodeString::~UnicodeString()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text.unlikely+0x24f): undefined reference to `icu_76::ByteSink::~ByteSink()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text.unlikely+0x26a): undefined reference to `icu_76::ByteSink::~ByteSink()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/tools.cpp.o:(.data.rel.ro._ZTIN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE[_ZTIN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE]+0x10): undefined reference to `typeinfo for icu_76::ByteSink'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/tools.cpp.o:(.data.rel.ro._ZTVN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE[_ZTVN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE]+0x28): undefined reference to `icu_76::ByteSink::GetAppendBuffer(int, int, char*, int, int*)'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/tools.cpp.o:(.data.rel.ro._ZTVN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE[_ZTVN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE]+0x30): undefined reference to `icu_76::ByteSink::Flush()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/suggestion.cpp.o: in function `zim::SuggestionDataBase::initXapianDb()':
suggestion.cpp:(.text+0x3aab): undefined reference to `icu_76::Locale::Locale(char const*, char const*, char const*, char const*)'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: suggestion.cpp:(.text+0x3b5e): undefined reference to `icu_76::Locale::~Locale()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/suggestion.cpp.o: in function `zim::SuggestionDataBase::initXapianDb() [clone .cold]':
suggestion.cpp:(.text.unlikely+0x708): undefined reference to `icu_76::Locale::~Locale()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/search.cpp.o: in function `zim::InternalDataBase::InternalDataBase(std::vector<zim::Archive, std::allocator<zim::Archive> > const&, bool)':
search.cpp:(.text+0x2666): undefined reference to `icu_76::Locale::Locale(char const*, char const*, char const*, char const*)'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: search.cpp:(.text+0x272f): undefined reference to `icu_76::Locale::~Locale()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/search.cpp.o: in function `zim::InternalDataBase::InternalDataBase(std::vector<zim::Archive, std::allocator<zim::Archive> > const&, bool) [clone .cold]':
search.cpp:(.text.unlikely+0x82a): undefined reference to `icu_76::Locale::~Locale()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/writer_xapianIndexer.cpp.o: in function `zim::writer::XapianIndexer::XapianIndexer(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, zim::writer::IndexingMode, bool)':
xapianIndexer.cpp:(.text+0xb38): undefined reference to `icu_76::Locale::Locale(char const*, char const*, char const*, char const*)'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: xapianIndexer.cpp:(.text+0x123e): undefined reference to `icu_76::Locale::~Locale()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/writer_xapianIndexer.cpp.o: in function `zim::writer::XapianIndexer::XapianIndexer(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, zim::writer::IndexingMode, bool) [clone .cold]':
xapianIndexer.cpp:(.text.unlikely+0x226): undefined reference to `icu_76::Locale::~Locale()'
collect2: error: ld returned 1 exit status
ninja: build stopped: subcommand failed.
```
### Additional context

[hydra goldendict-ng build failure](https://hydra.nixos.org/build/290744741)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05.20250218.73cf49b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/kdynjy1mbgkdg4p196v9gx6ljpf7q4nk-source`

### Notify maintainers

@fabaff
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/384684
