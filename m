From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencc: add passthru.updateScript
Date: Mon, 23 Sep 2024 16:56:44 +0000
Message-ID: <344004.patch.42960d743a87@nixpkgs.nixlore.dev>
In-Reply-To: <344004@nixpkgs.nixlore.dev>
References: <344004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344004/commits/42960d743a87684313e56251bcd97225e60a712d
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/opencc/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/text/opencc/default.nix b/pkgs/tools/text/opencc/default.nix
index fef7fbd9dbbb..a6e833de76e6 100644
--- a/pkgs/tools/text/opencc/default.nix
+++ b/pkgs/tools/text/opencc/default.nix
@@ -6,6 +6,7 @@
   python3,
   opencc,
   rapidjson,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation rec {
@@ -37,6 +38,10 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "USE_SYSTEM_RAPIDJSON" true)
   ];
 
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "ver."; };
+  };
+
   meta = with lib; {
     homepage = "https://github.com/BYVoid/OpenCC";
     license = licenses.asl20;
