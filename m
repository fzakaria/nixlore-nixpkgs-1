From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.instructor: disable benchmarking tests
Date: Mon, 26 May 2025 16:52:24 +0000
Message-ID: <411168.patch.918857cb90ac@nixpkgs.nixlore.dev>
In-Reply-To: <411168@nixpkgs.nixlore.dev>
References: <411168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411168/commits/918857cb90acce80e4cf8d6225006e7f128ee246
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/instructor/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/instructor/default.nix b/pkgs/development/python-modules/instructor/default.nix
index 97c1d863d189..3d804d36c8c9 100644
--- a/pkgs/development/python-modules/instructor/default.nix
+++ b/pkgs/development/python-modules/instructor/default.nix
@@ -88,8 +88,7 @@ buildPythonPackage rec {
     "test_raw_base64_autodetect_png"
 
     # Performance benchmarks that sometimes fail when running many parallel builds
-    "test_combine_system_messages_benchmark"
-    "test_extract_system_messages_benchmark"
+    "_benchmark"
   ];
 
   disabledTestPaths = [
