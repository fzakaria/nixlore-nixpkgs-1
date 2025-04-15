From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitlab: fix update script after global reformatting
Date: Tue, 15 Apr 2025 14:18:28 +0000
Message-ID: <398876.patch.ed0f4c46dec9@nixpkgs.nixlore.dev>
In-Reply-To: <398876@nixpkgs.nixlore.dev>
References: <398876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398876/commits/ed0f4c46dec9d8c67738d456e18240525bdd3f33
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 393343bee3682768ff18834b54c7e3979152bc08)
---
 pkgs/applications/version-management/gitlab/update.py | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/gitlab/update.py b/pkgs/applications/version-management/gitlab/update.py
index 1eb841c997f5..f10da7686472 100755
--- a/pkgs/applications/version-management/gitlab/update.py
+++ b/pkgs/applications/version-management/gitlab/update.py
@@ -216,7 +216,10 @@ def update_rubyenv():
 
     # Undo our gemset.nix patches so that bundix runs through
     subprocess.check_output(
-        ["sed", "-i", "-e", "1d", "-e", "s:\\${src}/::g", "gemset.nix"], cwd=rubyenv_dir
+        ["sed", "-i", "-e", "s|\\${src}/||g", "gemset.nix"], cwd=rubyenv_dir
+    )
+    subprocess.check_output(
+        ["sed", "-i", "-e", "s|^src:[[:space:]]||g", "gemset.nix"], cwd=rubyenv_dir
     )
 
     subprocess.check_output(["bundle", "lock"], cwd=rubyenv_dir)
@@ -227,7 +230,7 @@ def update_rubyenv():
             "sed",
             "-i",
             "-e",
-            "1i\\src:",
+            "1c\\src: {",
             "-e",
             's:path = \\(vendor/[^;]*\\);:path = "${src}/\\1";:g',
             "-e",
