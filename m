From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iperf3: patch to exit with 0 on SIGTERM
Date: Wed, 26 Feb 2025 21:42:51 +0000
Message-ID: <385398.patch.ac6bf7c4c610@nixpkgs.nixlore.dev>
In-Reply-To: <385398@nixpkgs.nixlore.dev>
References: <385398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385398/commits/ac6bf7c4c610282d147be7c06f8fa5b7b63b2fc2
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I.e. stop service cleanly under systemd. Will be part of the next
release.
---
 pkgs/tools/networking/iperf/3.nix | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/iperf/3.nix b/pkgs/tools/networking/iperf/3.nix
index 68b55e2cb4a4..ba0b473a24cc 100644
--- a/pkgs/tools/networking/iperf/3.nix
+++ b/pkgs/tools/networking/iperf/3.nix
@@ -24,13 +24,23 @@ stdenv.mkDerivation rec {
     "man"
   ];
 
-  patches = lib.optionals stdenv.hostPlatform.isMusl [
-    (fetchpatch {
-      url = "https://git.alpinelinux.org/aports/plain/main/iperf3/remove-pg-flags.patch?id=7f979fc51ae31d5c695d8481ba84a4afc5080efb";
-      name = "remove-pg-flags.patch";
-      sha256 = "0z3zsmf7ln08rg1mmzl8s8jm5gp8x62f5cxiqcmi8dcs2nsxwgbi";
-    })
-  ];
+  patches =
+    [
+      # Patch to exit with 0 on SIGTERM, i.e. stop service cleanly under
+      # systemd. Will be part of the next release.
+      (fetchpatch {
+        url = "https://github.com/esnet/iperf/commit/4bab9bc39d08069976c519868fefa11c35f6c3f0.patch";
+        name = "exit-with-0-on-sigterm.patch";
+        hash = "sha256-klW5UzPckJuZ/1Lx0hXJkGK+NyaqSn5AndBT4P+uajw=";
+      })
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isMusl [
+      (fetchpatch {
+        url = "https://git.alpinelinux.org/aports/plain/main/iperf3/remove-pg-flags.patch?id=7f979fc51ae31d5c695d8481ba84a4afc5080efb";
+        name = "remove-pg-flags.patch";
+        sha256 = "0z3zsmf7ln08rg1mmzl8s8jm5gp8x62f5cxiqcmi8dcs2nsxwgbi";
+      })
+    ];
 
   postInstall = ''
     ln -s $out/bin/iperf3 $out/bin/iperf
