From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.kdepim-runtime: backport patch recommended by upstream
Date: Tue, 24 Jun 2025 07:41:19 +0000
Message-ID: <419478.patch.33ce0ba4f9b5@nixpkgs.nixlore.dev>
In-Reply-To: <419478@nixpkgs.nixlore.dev>
References: <419478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419478/commits/33ce0ba4f9b590748289ad6b172b375f3736f389
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kdepim-runtime/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/kde/gear/kdepim-runtime/default.nix b/pkgs/kde/gear/kdepim-runtime/default.nix
index e3cd581afcd5..f210af44c828 100644
--- a/pkgs/kde/gear/kdepim-runtime/default.nix
+++ b/pkgs/kde/gear/kdepim-runtime/default.nix
@@ -1,4 +1,5 @@
 {
+  fetchpatch,
   mkKdeDerivation,
   pkg-config,
   shared-mime-info,
@@ -14,6 +15,15 @@
 mkKdeDerivation {
   pname = "kdepim-runtime";
 
+  # Backport patch recommended by upstream
+  # FIXME: remove in next update
+  patches = [
+    (fetchpatch {
+      url = "https://invent.kde.org/pim/kdepim-runtime/-/commit/25202045186262a081c960461a8b791f84fccb5c.patch";
+      hash = "sha256-D769X/v16drueNNr4HfbIZPpjNul8qiKHpOu0BNcbc8=";
+    })
+  ];
+
   extraNativeBuildInputs = [
     pkg-config
     shared-mime-info
