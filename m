From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.qtdeclarative: re-enable qml caching
Date: Sat, 05 Oct 2024 08:05:21 +0000
Message-ID: <339706.rc1788536156@nixpkgs.nixlore.dev>
In-Reply-To: <339706.rc1788534591@nixpkgs.nixlore.dev>
References: <339706@nixpkgs.nixlore.dev> <339706.rc1788534591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339706#discussion_r1788536156
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/patches/qtdeclarative-invalidate-caches-from-mismatched-store-paths.patch b/pkgs/development/libraries/qt-6/patches/qtdeclarative-invalidate-caches-from-mismatched-store-paths.patch
> @@ -0,0 +1,112 @@
> [...]
> ++        applicationHash.addData(QByteArrayView(qml_compile_hash, QML_COMPILE_HASH_LENGTH));
> ++
> ++        // We only care about the package, not the specific file path.
> ++        auto view = QCoreApplication::applicationFilePath().sliced(11); // len("/nix/store/")
> ++        auto pkgEndIdx = view.indexOf(QStringLiteral("/"));
> ++        if (pkgEndIdx != -1) view = view.sliced(0, pkgEndIdx);
> ++
> ++        QCryptographicHash::hashLength(QCryptographicHash::Sha1);

yeah, was going to use that instead of hardcoding 20 but it wasn't constexpr and I forgot to remove it
