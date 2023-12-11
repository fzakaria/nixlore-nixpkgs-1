From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/41] ukify: init systemd override
Date: Mon, 11 Dec 2023 15:09:25 +0000
Message-ID: <273567.patch.4baae000a546@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/4baae000a546e7f9ee11afb06674653add26cc8f
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably not the best way to deal with this (prefer splitting
ukify into a separate output?), but let's worry about that later.
---
 pkgs/os-specific/linux/systemd/default.nix | 2 +-
 pkgs/top-level/all-packages.nix            | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 01054fa7fc6b..0fb09da0b40a 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -148,7 +148,7 @@ assert withImportd -> withCompression;
 assert withCoredump -> withCompression;
 assert withHomed -> withCryptsetup;
 assert withHomed -> withPam;
-assert withUkify -> withEfi;
+assert withUkify -> withEfi && withBootloader;
 assert withRepart -> withCryptsetup;
 assert withBootloader -> withEfi;
 # passwdqc is not packaged in nixpkgs yet, if you want to fix this, please submit a PR.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af609d1e8a3a..b70eeccbc8e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28811,6 +28811,11 @@ with pkgs;
     withUkify = false;
     withBootloader = false;
   };
+  ukify = systemdMinimal.override {
+    withBootloader = true;
+    withEfi = true;
+    withUkify = true;
+  };
 
 
   udev =
