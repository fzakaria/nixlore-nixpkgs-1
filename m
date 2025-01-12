From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ejabberd: fix mod_matrix_gw
Date: Sun, 12 Jan 2025 18:34:15 +0000
Message-ID: <373257.patch.bbc6b219b947@nixpkgs.nixlore.dev>
In-Reply-To: <373257@nixpkgs.nixlore.dev>
References: <373257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373257/commits/bbc6b219b947b299af4c8ce38d6664512a67d36f
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejabberd/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index 5a2b939eff67..de16727c3bf6 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -19,6 +19,7 @@
   gawk,
   fetchFromGitHub,
   fetchgit,
+  fetchpatch2,
   beamPackages,
   nixosTests,
   withMysql ? false,
@@ -172,6 +173,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-9TyIgsinUpUbirwqg61EYnPB/OyE5vhl3MBMRihqAtE=";
   };
 
+  patches = [
+    # Fix json_encode_with_kv_list used in mod_matrix_gw
+    (fetchpatch2 {
+      url = "https://github.com/processone/ejabberd/commit/056635119c8b9f169f1c59cccbf81faab88a6712.patch?full_index=1";
+      hash = "sha256-53NMT/SwPtaeo8zaJ1JHW6HUZrxkITi731UOdsFAlJ4=";
+    })
+  ];
+
   passthru.tests = {
     inherit (nixosTests) ejabberd;
   };
