From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] sudo: Add sudoWithSssd variant
Date: Mon, 06 May 2024 18:14:16 +0000
Message-ID: <309612.patch.9d95171f2873@nixpkgs.nixlore.dev>
In-Reply-To: <309612@nixpkgs.nixlore.dev>
References: <309612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309612/commits/9d95171f287349d7ef4bdf880a4397deba88838c
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7aa15fb1b27..8e30bf204e73 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13294,6 +13294,10 @@ with pkgs;
 
   sudo = callPackage ../tools/security/sudo { };
 
+  sudoWithSssd = sudo.override {
+    withSssd = true;
+  };
+
   sudo-rs = callPackage ../tools/security/sudo-rs { };
 
   suidChroot = callPackage ../tools/system/suid-chroot { };
