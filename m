From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] protobuf_22: init at 22.4
Date: Fri, 08 Dec 2023 07:28:01 +0000
Message-ID: <272830.patch.c8454bfae3b3@nixpkgs.nixlore.dev>
In-Reply-To: <272830@nixpkgs.nixlore.dev>
References: <272830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272830/commits/c8454bfae3b3e9f2b63ce915fcf3911c3372577e
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/default.nix | 5 +++++
 pkgs/top-level/all-packages.nix                 | 1 +
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/protobuf/default.nix b/pkgs/development/libraries/protobuf/default.nix
index 727b977f819b..172d6db801a5 100644
--- a/pkgs/development/libraries/protobuf/default.nix
+++ b/pkgs/development/libraries/protobuf/default.nix
@@ -19,6 +19,11 @@ lib.makeScope pkgs.newScope(self: with self; {
     hash = "sha256-eI+mrsZAOLEsdyTC3B+K+GjD3r16CmPx1KJ2KhCwFdg=";
   };
 
+  protobuf_22 = callPackage ./generic.nix {
+    version = "22.4";
+    hash = "sha256-6G+TfXmE2frf5Okl5zxCOiT/V/+2meCoMLLPMrREUYk=";
+  };
+
   protobuf_21 = callPackage ./generic.nix {
     version = "21.12";
     hash = "sha256-VZQEFHq17UsTH5CZZOcJBKiScGV2xPJ/e6gkkVliRCU=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cfd1a3d1139c..319be86b0668 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24583,6 +24583,7 @@ with pkgs;
     protobuf_25
     protobuf_24
     protobuf_23
+    protobuf_22
     protobuf_21
     protobuf3_20
     protobuf_3_20
