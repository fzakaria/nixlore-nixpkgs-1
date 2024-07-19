From: "sunder" <evenquantity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] errands: add update script
Date: Fri, 19 Jul 2024 17:35:53 +0000
Message-ID: <328490.patch.1c69d6e60d26@nixpkgs.nixlore.dev>
In-Reply-To: <328490@nixpkgs.nixlore.dev>
References: <328490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328490/commits/1c69d6e60d26a40753c4f70d630e386df211fbbe
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/errands/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/er/errands/package.nix b/pkgs/by-name/er/errands/package.nix
index 5c43079ed0f1..e47f4a33dca6 100644
--- a/pkgs/by-name/er/errands/package.nix
+++ b/pkgs/by-name/er/errands/package.nix
@@ -14,6 +14,7 @@
   libportal,
   gtk4,
   gtksourceview5,
+  gitUpdater,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "errands";
@@ -59,6 +60,10 @@ python3Packages.buildPythonApplication rec {
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
   meta = {
     description = "Manage your tasks";
     changelog = "https://github.com/mrvladus/Errands/releases/tag/${version}";
