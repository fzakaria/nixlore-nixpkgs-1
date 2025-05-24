From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipgrab: 3.9.7 -> 3.9.10
Date: Sat, 24 May 2025 11:00:49 +0000
Message-ID: <410481.patch.734fa9e83840@nixpkgs.nixlore.dev>
In-Reply-To: <410481@nixpkgs.nixlore.dev>
References: <410481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410481/commits/734fa9e838407af237c900d1178503773f9d7520
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/clipgrab/default.nix  |  4 +-
 .../video/clipgrab/yt-dlp-path.patch          | 49 +++++++++++++++----
 2 files changed, 42 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/video/clipgrab/default.nix b/pkgs/applications/video/clipgrab/default.nix
index 0ac6cae8d569..8ae7352d5ff2 100644
--- a/pkgs/applications/video/clipgrab/default.nix
+++ b/pkgs/applications/video/clipgrab/default.nix
@@ -17,10 +17,10 @@
 
 mkDerivation rec {
   pname = "clipgrab";
-  version = "3.9.7";
+  version = "3.9.10";
 
   src = fetchurl {
-    sha256 = "sha256-9H8raJd6MyyFICY8WUZQGLJ4teKPJUiQfqbu1HWAVIw=";
+    sha256 = "sha256-5shHv3hPccFgEPOE8J3YIi0Qxz+jcmSW14E49uczBJI=";
     # The .tar.bz2 "Download" link is a binary blob, the source is the .tar.gz!
     url = "https://download.clipgrab.org/${pname}-${version}.tar.gz";
   };
diff --git a/pkgs/applications/video/clipgrab/yt-dlp-path.patch b/pkgs/applications/video/clipgrab/yt-dlp-path.patch
index 5a9a4b6dcc48..ce6c666cd46e 100644
--- a/pkgs/applications/video/clipgrab/yt-dlp-path.patch
+++ b/pkgs/applications/video/clipgrab/yt-dlp-path.patch
@@ -17,8 +17,8 @@
  }
 --- a/youtube_dl.cpp
 +++ b/youtube_dl.cpp
-@@ -8,52 +8,16 @@ YoutubeDl::YoutubeDl()
- QString YoutubeDl::path = QString();
+@@ -9,81 +9,17 @@ QString YoutubeDl::path = QString();
+ QString YoutubeDl::pythonCaFile = QString();
  
  QString YoutubeDl::find(bool force) {
 -    if (!force && !path.isEmpty()) return path;
@@ -63,24 +63,55 @@
  
 -    QString execPath = QCoreApplication::applicationDirPath();
 -    QProcessEnvironment env = QProcessEnvironment::systemEnvironment();
--    env.insert("PATH", execPath + ":" + env.value("PATH"));
--    process->setEnvironment(env.toStringList());
--
++    process->setProgram(path);
+ 
 -    #if defined Q_OS_WIN
+-        env.insert("PATH", QDir::toNativeSeparators(execPath) + ";" + env.value("PATH"));
 -        process->setProgram(execPath + "/python/python.exe");
+-    #elif defined Q_OS_MAC
+-        QDir pythonDir(execPath + "/../Frameworks/Python.framework/Versions/Current/bin");
+-        QString pythonPath = pythonDir.canonicalPath() + "/python3";
+-        if (QFile::exists(pythonPath)) {
+-            if (pythonCaFile.isEmpty()) {
+-                QProcess* caFileProcess = new QProcess();
+-                caFileProcess->setProgram(pythonPath);
+-                caFileProcess->setProcessEnvironment(env);
+-                caFileProcess->setArguments(QStringList() << "-m" << "pip._vendor.certifi");
+-                caFileProcess->start();
+-                caFileProcess->waitForFinished(10000);
+-                pythonCaFile = caFileProcess->readLine().trimmed();
+-                QString error = caFileProcess->readAllStandardError();
+-                if (!error.isEmpty()) {
+-                    qDebug() << "Error finding Python certificates" << error;
+-                }
+-                qDebug() << "Using SSL_CERT_FILE" << pythonCaFile;
+-            }
+-        } else {
+-            pythonPath = QStandardPaths::findExecutable("python3");
+-        }
+-
+-        if (!pythonCaFile.isEmpty()) {
+-            env.insert("SSL_CERT_FILE", pythonCaFile);
+-        }
+-
+-        env.insert("PATH", execPath + ":" + env.value("PATH"));
+-        process->setProgram(pythonPath);
 -    #else
+-        env.insert("PATH", execPath + ":" + env.value("PATH"));
 -        process->setProgram(QStandardPaths::findExecutable("python3"));
 -    #endif
-+    process->setProgram(path);
- 
+-    
      QSettings settings;
      QStringList proxyArguments;
-@@ -81,7 +45,7 @@ QProcess* YoutubeDl::instance(QString path, QStringList arguments) {
+     if (settings.value("UseProxy", false).toBool()) {
+@@ -110,9 +46,8 @@ QProcess* YoutubeDl::instance(QString path, QStringList arguments) {
          networkArguments << "--force-ipv4";
      }
  
 -    process->setArguments(QStringList() << path << arguments << proxyArguments << networkArguments);
 +    process->setArguments(QStringList() << arguments << proxyArguments << networkArguments);
+     process->setWorkingDirectory(QDir::tempPath());
+-    process->setProcessEnvironment(env);
+     
      return process;
  }
- 
