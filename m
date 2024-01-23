From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpc-qt: 23.02 -> 23.12
Date: Tue, 23 Jan 2024 12:50:44 +0000
Message-ID: <280943.c1905993801@nixpkgs.nixlore.dev>
In-Reply-To: <280943@nixpkgs.nixlore.dev>
References: <280943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280943#issuecomment-1905993801
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo this builds after applying this patch

```
[nix-shell:~/.cache/nixpkgs-review/pr-280943/nixpkgs]$ git diff
diff --git a/pkgs/applications/video/mpc-qt/default.nix b/pkgs/applications/video/mpc-qt/default.nix
index 522fcf7754a5..9bb23b548e3f 100644
--- a/pkgs/applications/video/mpc-qt/default.nix
+++ b/pkgs/applications/video/mpc-qt/default.nix
@@ -4,6 +4,7 @@
 , pkg-config
 , qmake
 , qttools
+, qtbase
 , mpv
 , wrapQtAppsHook
 , gitUpdater
@@ -35,6 +36,10 @@ stdenv.mkDerivation rec {
     substituteInPlace lconvert.pri --replace "qtPrepareTool(LCONVERT, lconvert)" "qtPrepareTool(LCONVERT, lconvert, , , ${qttools}/bin)"
   '';
 
+  postConfigure = ''
+    substituteInPlace Makefile --replace ${qtbase}/bin/lrelease ${qttools.dev}/bin/lrelease
+  '';
+
   qmakeFlags = [
     "MPCQT_VERSION=${version}"
   ];
```
