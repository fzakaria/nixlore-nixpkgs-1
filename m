From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [BUG] qt6.qtwebengine missing opus codecs
Date: Mon, 13 Jan 2025 18:37:42 +0000
Message-ID: <363604.c2587914890@nixpkgs.nixlore.dev>
In-Reply-To: <363604@nixpkgs.nixlore.dev>
References: <363604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363604#issuecomment-2587914890
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested rebuilding qutebrowser with:
```diff
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -194,7 +194,7 @@ qtModule {
       "-DQT_FEATURE_pdf_xfa_png=ON"
       "-DQT_FEATURE_pdf_xfa_tiff=ON"
       "-DQT_FEATURE_webengine_system_libevent=ON"
-      "-DQT_FEATURE_webengine_system_ffmpeg=ON"
+      # "-DQT_FEATURE_webengine_system_ffmpeg=ON"
       # android only. https://bugreports.qt.io/browse/QTBUG-100293
       # "-DQT_FEATURE_webengine_native_spellchecker=ON"
       "-DQT_FEATURE_webengine_sanitizer=ON"
```
It works!
