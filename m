From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf_27: init at 27.0
Date: Thu, 23 May 2024 03:54:52 +0000
Message-ID: <313857.patch.76d959e798b2@nixpkgs.nixlore.dev>
In-Reply-To: <313857@nixpkgs.nixlore.dev>
References: <313857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313857/commits/76d959e798b2730a9899b4040464a1bf385f5ced
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/27.nix | 6 ++++++
 pkgs/top-level/all-packages.nix            | 2 ++
 2 files changed, 8 insertions(+)
 create mode 100644 pkgs/development/libraries/protobuf/27.nix

diff --git a/pkgs/development/libraries/protobuf/27.nix b/pkgs/development/libraries/protobuf/27.nix
new file mode 100644
index 000000000000..8b80ad681c1c
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/27.nix
@@ -0,0 +1,6 @@
+{ callPackage, ... } @ args:
+
+callPackage ./generic.nix ({
+  version = "27.0";
+  hash = "sha256-QVgDGyNTCSYU/rXTMcHUefUGVjwkkjnpq0Kq+eXK/bo=";
+} // args)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ac2f98ab11d..29f52b02fdb8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23880,6 +23880,7 @@ with pkgs;
 
   inherit
     ({
+      protobuf_27 = callPackage ../development/libraries/protobuf/27.nix { };
       protobuf_26 = callPackage ../development/libraries/protobuf/26.nix { };
       protobuf_25 = callPackage ../development/libraries/protobuf/25.nix { };
       protobuf_24 = callPackage ../development/libraries/protobuf/24.nix { };
@@ -23893,6 +23894,7 @@ with pkgs;
         abseil-cpp = abseil-cpp_202103;
       };
     })
+    protobuf_27
     protobuf_26
     protobuf_25
     protobuf_24
