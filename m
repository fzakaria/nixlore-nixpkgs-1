From: =?utf-8?q?Nguy=E1=BB=85n_Gia_Phong?= <cnx@loang.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phylactery: 0.1.2 -> 0.2.0
Date: Wed, 17 Jul 2024 17:34:44 +0000
Message-ID: <327979.patch.02449742b77e@nixpkgs.nixlore.dev>
In-Reply-To: <327979@nixpkgs.nixlore.dev>
References: <327979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327979/commits/02449742b77e64e0d27d5fa055d2468af60eada6
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/phylactery/default.nix | 18 ++++++------------
 pkgs/servers/web-apps/phylactery/go.mod      |  3 ---
 2 files changed, 6 insertions(+), 15 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/phylactery/go.mod

diff --git a/pkgs/servers/web-apps/phylactery/default.nix b/pkgs/servers/web-apps/phylactery/default.nix
index 2dfccdabbb98..43c6032f101f 100644
--- a/pkgs/servers/web-apps/phylactery/default.nix
+++ b/pkgs/servers/web-apps/phylactery/default.nix
@@ -1,22 +1,16 @@
-{ lib, buildGoModule, fetchFromSourcehut, nixosTests }:
+{ lib, buildGoModule, fetchzip, nixosTests }:
 
 buildGoModule rec {
   pname = "phylactery";
-  version = "0.1.2";
+  version = "0.2.0";
 
-  src = fetchFromSourcehut {
-    owner = "~cnx";
-    repo = pname;
-    rev = version;
-    hash = "sha256-HQN6wJ/4YeuQaDcNgdHj0RgYnn2NxXGRfxybmv60EdQ=";
+  src = fetchzip {
+    url = "https://trong.loang.net/phylactery/snapshot/phylactery-${version}.tar.gz";
+    hash = "sha256-UokK6rVjpzbcKOkZteo5kU7rFMm1meBUM4bkYAYM8rI=";
   };
 
   vendorHash = null;
 
-  preBuild = ''
-    cp ${./go.mod} go.mod
-  '';
-
   ldflags = [ "-s" "-w" ];
 
   passthru.tests.phylactery = nixosTests.phylactery;
@@ -24,7 +18,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Old school comic web server";
     mainProgram = "phylactery";
-    homepage = "https://git.sr.ht/~cnx/phylactery";
+    homepage = "https://trong.loang.net/phylactery/about";
     license = licenses.agpl3Plus;
     maintainers = with maintainers; [ McSinyx ];
     platforms = platforms.all;
diff --git a/pkgs/servers/web-apps/phylactery/go.mod b/pkgs/servers/web-apps/phylactery/go.mod
deleted file mode 100644
index 4ec9652e23fe..000000000000
--- a/pkgs/servers/web-apps/phylactery/go.mod
+++ /dev/null
@@ -1,3 +0,0 @@
-module git.sr.ht/~cnx/phylactery
-
-go 1.18
