From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.qtdeclarative: re-enable qml caching
Date: Thu, 05 Sep 2024 07:26:42 +0000
Message-ID: <339706.rc1744947931@nixpkgs.nixlore.dev>
In-Reply-To: <339706@nixpkgs.nixlore.dev>
References: <339706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339706#discussion_r1744947931
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/patches/qtdeclarative-include-store-paths-in-qmlc-paths.patch b/pkgs/development/libraries/qt-6/patches/qtdeclarative-include-store-paths-in-qmlc-paths.patch
> @@ -0,0 +1,28 @@
> [...]
> +     const QString localSourcePath = QQmlFile::urlToLocalFileOrQrc(url);
> +     const QString cacheFileSuffix = QFileInfo(localSourcePath + QLatin1Char('c')).completeSuffix();
> +     QCryptographicHash fileNameHash(QCryptographicHash::Sha1);
> ++
> ++    if (url.scheme() == QStringLiteral("qrc")) {
> ++        const QString applicationPath = QCoreApplication::applicationFilePath();
> ++
> ++        if (applicationPath.startsWith(QStringLiteral("/nix/store/")))

Should probably have a comment here explaining why keying on just the binary store path works.
