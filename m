From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] faust2jack: fix strictDeps build
Date: Sat, 04 Jan 2025 22:08:14 +0000
Message-ID: <370993.patch.89c19152d62c@nixpkgs.nixlore.dev>
In-Reply-To: <370993@nixpkgs.nixlore.dev>
References: <370993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370993/commits/89c19152d62c3741cf4c7c7e8b60ec558d4c4c4a
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/faust/faust2jack.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/audio/faust/faust2jack.nix b/pkgs/applications/audio/faust/faust2jack.nix
index 77f9b3910234..01596d27ac84 100644
--- a/pkgs/applications/audio/faust/faust2jack.nix
+++ b/pkgs/applications/audio/faust/faust2jack.nix
@@ -1,4 +1,5 @@
 {
+  bash,
   faust,
   gtk2,
   jack2,
@@ -17,6 +18,10 @@ faust.wrapWithBuildEnv {
     "faust2jackconsole"
   ];
 
+  buildInputs = [
+    bash # required for some scripts
+  ];
+
   propagatedBuildInputs = [
     gtk2
     jack2
