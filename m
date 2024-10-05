From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.qtdeclarative: re-enable qml caching
Date: Sat, 05 Oct 2024 12:20:44 +0000
Message-ID: <339706.rc1788577574@nixpkgs.nixlore.dev>
In-Reply-To: <339706.rc1788533318@nixpkgs.nixlore.dev>
References: <339706@nixpkgs.nixlore.dev> <339706.rc1788533318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339706#discussion_r1788577574
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/patches/qtdeclarative-invalidate-caches-from-mismatched-store-paths.patch b/pkgs/development/libraries/qt-6/patches/qtdeclarative-invalidate-caches-from-mismatched-store-paths.patch
> @@ -0,0 +1,112 @@
> [...]
> + #if defined(QML_COMPILE_HASH) && defined(QML_COMPILE_HASH_LENGTH) && QML_COMPILE_HASH_LENGTH > 0
> +@@ -44,6 +46,36 @@ __attribute__((section(".qml_compile_hash")))
> + const char qml_compile_hash[QV4::CompiledData::QmlCompileHashSpace] = QML_COMPILE_HASH;
> + static_assert(sizeof(QV4::CompiledData::Unit::libraryVersionHash) > QML_COMPILE_HASH_LENGTH,
> +               "Compile hash length exceeds reserved size in data structure. Please adjust and bump the format version");
> ++
> ++bool nix__isNixApplication() {
> ++  static const bool value = QCoreApplication::applicationFilePath().startsWith(QStringLiteral("/nix/store/"));

`replaceVars` + `builtins.storeDir` would be the thing to do here.
