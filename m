From: =?utf-8?q?Andr=C3=A9_Breda?= <andrebreda@tecnico.ulisboa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ffsubsync: fix build by adding a Python 3.12 patch
Date: Wed, 07 Aug 2024 21:47:54 +0000
Message-ID: <333098.patch.700b1e637c32@nixpkgs.nixlore.dev>
In-Reply-To: <333098@nixpkgs.nixlore.dev>
References: <333098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333098/commits/700b1e637c32f50ae7013d7bfd42de967a128547
X-GitHub-Login: abread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffsubsync/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ff/ffsubsync/package.nix b/pkgs/by-name/ff/ffsubsync/package.nix
index 47321cbe5a41..f247edf6e2aa 100644
--- a/pkgs/by-name/ff/ffsubsync/package.nix
+++ b/pkgs/by-name/ff/ffsubsync/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   python3,
 }:
 
@@ -16,6 +17,14 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-ZdKZeKfAUe/FXLOur9Btb5RgXewmy3EHunQphqlxpIc=";
   };
 
+  patches = [
+    # updates for python 3.12 (not currently included in a release)
+    (fetchpatch {
+      url = "https://github.com/smacke/ffsubsync/commit/de75bdbfe846b3376f8c0bcfe2e5e5db82d7ff20.patch";
+      hash = "sha256-JN7F9H9G8HK2aLOlm/Ec+GsWnU+65f1P658nq8FbAjo=";
+    })
+  ];
+
   nativeBuildInputs = with python3.pkgs; [ setuptools ];
 
   propagatedBuildInputs = with python3.pkgs; [
