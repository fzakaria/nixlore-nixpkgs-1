From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] faust2lv2: fix cross / strictDeps build
Date: Fri, 03 Jan 2025 12:57:01 +0000
Message-ID: <370582.patch.249322d5a404@nixpkgs.nixlore.dev>
In-Reply-To: <370582@nixpkgs.nixlore.dev>
References: <370582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370582/commits/249322d5a40474f47c78d49488ed3b6932bed6f7
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/faust/faust2lv2.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/audio/faust/faust2lv2.nix b/pkgs/applications/audio/faust/faust2lv2.nix
index 92c2e9df9423..4a310440ad8a 100644
--- a/pkgs/applications/audio/faust/faust2lv2.nix
+++ b/pkgs/applications/audio/faust/faust2lv2.nix
@@ -1,4 +1,5 @@
 {
+  bash,
   boost,
   faust,
   lv2,
@@ -9,6 +10,10 @@ faust.wrapWithBuildEnv {
 
   baseName = "faust2lv2";
 
+  buildInputs = [
+    bash
+  ];
+
   propagatedBuildInputs = [
     boost
     lv2
