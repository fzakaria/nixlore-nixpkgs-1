From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] qlog: fix installation on darwin
Date: Sat, 19 Apr 2025 17:02:02 +0000
Message-ID: <400125.patch.f3a43d899f27@nixpkgs.nixlore.dev>
In-Reply-To: <400125@nixpkgs.nixlore.dev>
References: <400125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400125/commits/f3a43d899f2755265ea964d58acd2f54a09986d9
X-GitHub-Login: khabdrick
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
