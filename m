From: "J. T. Elscott" <78996170+99jte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kdePackages.khelpcenter: runtime dependency on kio-extras (through wrapQtAppsHook) to retrieve manpages
Date: Thu, 13 Mar 2025 19:04:11 +0000
Message-ID: <389602.patch.513de13f422f@nixpkgs.nixlore.dev>
In-Reply-To: <389602@nixpkgs.nixlore.dev>
References: <389602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389602/commits/513de13f422f23f358e4d38149c8ce83fe2e3aa3
X-GitHub-Login: 99jte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/khelpcenter/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/kde/gear/khelpcenter/default.nix b/pkgs/kde/gear/khelpcenter/default.nix
index e69cd63a7d53..795ec3b4aeb3 100644
--- a/pkgs/kde/gear/khelpcenter/default.nix
+++ b/pkgs/kde/gear/khelpcenter/default.nix
@@ -5,6 +5,7 @@
   xapian,
   man-db,
   python3,
+  kio-extras,
 }:
 mkKdeDerivation {
   pname = "khelpcenter";
@@ -13,6 +14,7 @@ mkKdeDerivation {
     qtwebengine
     xapian
     python3
+    kio-extras
   ];
   patches = [
     (replaceVars ./use_nix_paths_for_mansearch_utilities.patch {
