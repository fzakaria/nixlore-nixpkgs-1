From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qlog: fix installation on darwin
Date: Sat, 19 Apr 2025 13:30:46 +0000
Message-ID: <400076.patch.1067399806ae@nixpkgs.nixlore.dev>
In-Reply-To: <400076@nixpkgs.nixlore.dev>
References: <400076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400076/commits/1067399806ae2d37c0e26482f17f2e6011e326c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlog/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ql/qlog/package.nix b/pkgs/by-name/ql/qlog/package.nix
index 8d64864c4841..b6aef313ad21 100644
--- a/pkgs/by-name/ql/qlog/package.nix
+++ b/pkgs/by-name/ql/qlog/package.nix
@@ -43,6 +43,12 @@ stdenv.mkDerivation rec {
     qt6.wrapQtAppsHook
   ];
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/{Applications,bin}
+    mv $out/{qlog.app,Applications}
+    ln -s $out/Applications/qlog.app/Contents/MacOS/qlog $out/bin/qlog
+  '';
+
   meta = {
     description = "Amateur radio logbook software";
     mainProgram = "qlog";
