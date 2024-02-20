From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] icu74: init at 74.2
Date: Tue, 20 Feb 2024 20:33:25 +0000
Message-ID: <290266.patch.6f7960cfc257@nixpkgs.nixlore.dev>
In-Reply-To: <290266@nixpkgs.nixlore.dev>
References: <290266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290266/commits/6f7960cfc2578ffaf43c6d8452f6e7dd49871c8e
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://icu.unicode.org/download/74
---
 pkgs/development/libraries/icu/default.nix | 5 +++++
 pkgs/top-level/all-packages.nix            | 1 +
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/icu/default.nix b/pkgs/development/libraries/icu/default.nix
index 24196f1ec2c1..7b0d295a98ea 100644
--- a/pkgs/development/libraries/icu/default.nix
+++ b/pkgs/development/libraries/icu/default.nix
@@ -6,6 +6,11 @@ let
   };
 in
 {
+  icu74 = make-icu {
+    version = "74.2";
+    hash = "sha256-aNsIIhKpbW9T411g9H04uWLp+dIHp0z6x4Apro/14Iw=";
+    nativeBuildRoot = buildPackages.icu74.override { buildRootOnly = true; };
+  };
   icu73 = make-icu {
     version = "73.2";
     hash = "sha256-gYqAcS7TyqzZtlIwXgGvx/oWfm8ulJltpEuQwqtgTOE=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b858a42a201b..d8e5925faab8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21980,6 +21980,7 @@ with pkgs;
     icu71
     icu72
     icu73
+    icu74
   ;
 
   icu = icu73;
