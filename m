From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf_29: init at 29.0
Date: Wed, 27 Nov 2024 22:58:50 +0000
Message-ID: <359696.patch.9ea0de6394c7@nixpkgs.nixlore.dev>
In-Reply-To: <359696@nixpkgs.nixlore.dev>
References: <359696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359696/commits/9ea0de6394c7b7d616b55f369ab19c63fce45894
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/29.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix            | 2 ++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/development/libraries/protobuf/29.nix

diff --git a/pkgs/development/libraries/protobuf/29.nix b/pkgs/development/libraries/protobuf/29.nix
new file mode 100644
index 000000000000..07c5b6b1d307
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/29.nix
@@ -0,0 +1,9 @@
+{ callPackage, ... }@args:
+
+callPackage ./generic.nix (
+  {
+    version = "29.0";
+    hash = "sha256-7t5aL8K8hRhE3V8YUQXQmihWMy+KGeS+msRakmonLUM=";
+  }
+  // args
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b6419813241..1f13594a9445 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10660,6 +10660,7 @@ with pkgs;
 
   inherit
     ({
+      protobuf_29 = callPackage ../development/libraries/protobuf/29.nix { };
       protobuf_28 = callPackage ../development/libraries/protobuf/28.nix { };
       protobuf_27 = callPackage ../development/libraries/protobuf/27.nix { };
       protobuf_26 = callPackage ../development/libraries/protobuf/26.nix { };
@@ -10672,6 +10673,7 @@ with pkgs;
         abseil-cpp = abseil-cpp_202103;
       };
     })
+    protobuf_29
     protobuf_28
     protobuf_27
     protobuf_26
