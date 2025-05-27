From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typescript: 5.8.2 -> 5.8.3
Date: Tue, 27 May 2025 18:00:21 +0000
Message-ID: <411350.c2913463884@nixpkgs.nixlore.dev>
In-Reply-To: <411350@nixpkgs.nixlore.dev>
References: <411350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411350#issuecomment-2913463884
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched the source to npmjs, which fixed the `ags_1` type error. This issue might resurface with TS 5.9, but this patch update shouldn't break it.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411350`
Commit: `a10e9af363dfdcd5f8b7c6a11c76e8f0ec9f9c27`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- imgbrd-grabber

  :white_check_mark: 16 packages built:

- ags_1
- angular-language-server
- autobrr
- decibels
- gnomeExtensions.pop-shell
- haskellPackages.aeson-typescript
- haskellPackages.aeson-typescript.doc
- kdePackages.karousel
- mqtt-explorer
- opcua-commander
- spectral-language-server
- typescript
- typescript-language-server
- vimPlugins.YouCompleteMe
- weylus
- ycmd

---

Error logs: `x86_64-linux`

imgbrd-grabber
<pre>  189 |     if( cypher.count() < 3 )
      |         ~~~~~~~~~~~~^~
/nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0/include/QtCore/qbytearray.h:501:22: note: declared here
  501 |     inline qsizetype count() const noexcept { return size(); }
      |                      ^~~~~
/build/source/src/lib/vendor/simplecrypt.cpp:204:21: warning: 'qsizetype QByteArray::count() const' is deprecated: Use size() or length() instead. [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  204 |     int cnt(ba.count());
      |             ~~~~~~~~^~
/nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0/include/QtCore/qbytearray.h:501:22: note: declared here
  501 |     inline qsizetype count() const noexcept { return size(); }
      |                      ^~~~~
/build/source/src/lib/vendor/simplecrypt.cpp:228:37: warning: 'quint16 qChecksum(const char*, qsizetype, Qt::ChecksumType)' is deprecated: Use the QByteArrayView overload. [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  228 |         quint16 checksum = qChecksum(ba.constData(), ba.length());
      |                            ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0/include/QtCore/qbytearrayview.h:408:16: note: declared here
  408 | inline quint16 qChecksum(const char *s, qsizetype len,
      |                ^~~~~~~~~
[ 68%] Linking CXX static library liblib.a
[ 68%] Built target lib
make: *** [Makefile:166: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- imgbrd-grabber

  :white_check_mark: 16 packages built:

- ags_1
- angular-language-server
- autobrr
- decibels
- gnomeExtensions.pop-shell
- haskellPackages.aeson-typescript
- haskellPackages.aeson-typescript.doc
- kdePackages.karousel
- mqtt-explorer
- opcua-commander
- spectral-language-server
- typescript
- typescript-language-server
- vimPlugins.YouCompleteMe
- weylus
- ycmd

---

Error logs: `aarch64-linux`

imgbrd-grabber
<pre>  172 |                 if (it.value().type() == QVariant::Type::Int) {
      |                                                          ^~~
/nix/store/0wgwpdid7hbb0zd0x667ycsh69scimnf-qtbase-6.9.0/include/QtCore/qvariant.h:142:70: note: declared here
  142 |     enum QT_DEPRECATED_VERSION_X_6_0("Use QMetaType::Type instead.") Type
      |                                                                      ^~~~
/build/source/src/lib/vendor/qt-google-analytics/qt-google-analytics.cpp:181:36: warning: 'QVariant::Type QVariant::type() const' is deprecated: Use typeId() or metaType(). [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  181 |                 if (it.value().type() == QVariant::Type::Int) {
      |                     ~~~~~~~~~~~~~~~^~
/nix/store/0wgwpdid7hbb0zd0x667ycsh69scimnf-qtbase-6.9.0/include/QtCore/qvariant.h:432:10: note: declared here
  432 |     Type type() const
      |          ^~~~
/build/source/src/lib/vendor/qt-google-analytics/qt-google-analytics.cpp:181:58: warning: 'Type' is deprecated: Use QMetaType::Type instead. [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  181 |                 if (it.value().type() == QVariant::Type::Int) {
      |                                                          ^~~
/nix/store/0wgwpdid7hbb0zd0x667ycsh69scimnf-qtbase-6.9.0/include/QtCore/qvariant.h:142:70: note: declared here
  142 |     enum QT_DEPRECATED_VERSION_X_6_0("Use QMetaType::Type instead.") Type
      |                                                                      ^~~~
[ 68%] Linking CXX static library liblib.a
[ 68%] Built target lib
make: *** [Makefile:166: all] Error 2</pre>

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- imgbrd-grabber

  :white_check_mark: 12 packages built:

- angular-language-server
- autobrr
- haskellPackages.aeson-typescript
- haskellPackages.aeson-typescript.doc
- mqtt-explorer
- opcua-commander
- spectral-language-server
- typescript
- typescript-language-server
- vimPlugins.YouCompleteMe
- weylus
- ycmd

---

Error logs: `x86_64-darwin`

imgbrd-grabber
<pre>      |                                    ^
/tmp/nix-build-imgbrd-grabber-7.13.0.drv-0/source/src/lib/vendor/simplecrypt.cpp:228:28: warning: 'qChecksum' is deprecated: Use the QByteArrayView overload. [-Wdeprecated-declarations]
  228 |         quint16 checksum = qChecksum(ba.constData(), ba.length());
      |                            ^
/nix/store/1ik5d0xb0f8l2bqmqjspxgr0dzwjg52w-qtbase-6.9.0/lib/QtCore.framework/Headers/qbytearrayview.h:407:1: note: 'qChecksum' has been explicitly marked deprecated here
  407 | QT_DEPRECATED_VERSION_X_6_0("Use the QByteArrayView overload.")
      | ^
/nix/store/1ik5d0xb0f8l2bqmqjspxgr0dzwjg52w-qtbase-6.9.0/lib/QtCore.framework/Headers/qtdeprecationmarkers.h:141:44: note: expanded from macro 'QT_DEPRECATED_VERSION_X_6_0'
  141 | # define QT_DEPRECATED_VERSION_X_6_0(text) QT_DEPRECATED_X(text)
      |                                            ^
/nix/store/1ik5d0xb0f8l2bqmqjspxgr0dzwjg52w-qtbase-6.9.0/lib/QtCore.framework/Headers/qtdeprecationmarkers.h:29:33: note: expanded from macro 'QT_DEPRECATED_X'
   29 | #  define QT_DEPRECATED_X(text) Q_DECL_DEPRECATED_X(text)
      |                                 ^
/nix/store/1ik5d0xb0f8l2bqmqjspxgr0dzwjg52w-qtbase-6.9.0/lib/QtCore.framework/Headers/qcompilerdetection.h:996:36: note: expanded from macro 'Q_DECL_DEPRECATED_X'
  996 | #  define Q_DECL_DEPRECATED_X(x) [[deprecated(x)]]
      |                                    ^
7 warnings generated.
[ 68%] Linking CXX static library liblib.a
[ 68%] Built target lib
make: *** [Makefile:166: all] Error 2</pre>

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- imgbrd-grabber

  :white_check_mark: 12 packages built:

- angular-language-server
- autobrr
- haskellPackages.aeson-typescript
- haskellPackages.aeson-typescript.doc
- mqtt-explorer
- opcua-commander
- spectral-language-server
- typescript
- typescript-language-server
- vimPlugins.YouCompleteMe
- weylus
- ycmd

---

Error logs: `aarch64-darwin`

imgbrd-grabber
<pre>/tmp/nix-build-imgbrd-grabber-7.13.0.drv-0/source/src/lib/vendor/simplecrypt.cpp:228:28: warning: 'qChecksum' is deprecated: Use the QByteArrayView overload. [-Wdeprecated-declarations]
  228 |         quint16 checksum = qChecksum(ba.constData(), ba.length());
      |                            ^
/nix/store/ans578j47ld69xa5z4rxm4k2w6rdmc30-qtbase-6.9.0/lib/QtCore.framework/Headers/qbytearrayview.h:407:1: note: 'qChecksum' has been explicitly marked deprecated here
  407 | QT_DEPRECATED_VERSION_X_6_0("Use the QByteArrayView overload.")
      | ^
/nix/store/ans578j47ld69xa5z4rxm4k2w6rdmc30-qtbase-6.9.0/lib/QtCore.framework/Headers/qtdeprecationmarkers.h:141:44: note: expanded from macro 'QT_DEPRECATED_VERSION_X_6_0'
  141 | # define QT_DEPRECATED_VERSION_X_6_0(text) QT_DEPRECATED_X(text)
      |                                            ^
/nix/store/ans578j47ld69xa5z4rxm4k2w6rdmc30-qtbase-6.9.0/lib/QtCore.framework/Headers/qtdeprecationmarkers.h:29:33: note: expanded from macro 'QT_DEPRECATED_X'
   29 | #  define QT_DEPRECATED_X(text) Q_DECL_DEPRECATED_X(text)
      |                                 ^
/nix/store/ans578j47ld69xa5z4rxm4k2w6rdmc30-qtbase-6.9.0/lib/QtCore.framework/Headers/qcompilerdetection.h:996:36: note: expanded from macro 'Q_DECL_DEPRECATED_X'
  996 | #  define Q_DECL_DEPRECATED_X(x) [[deprecated(x)]]
      |                                    ^
7 warnings generated.
6 warnings generated.
[ 68%] Linking CXX static library liblib.a
[ 68%] Built target lib
make: *** [Makefile:166: all] Error 2</pre>
