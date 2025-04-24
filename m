From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gitlab: Reformat gemset.nix after updating with update.py
Date: Thu, 24 Apr 2025 09:36:38 +0000
Message-ID: <401372.patch.2ce423800edf@nixpkgs.nixlore.dev>
In-Reply-To: <401372@nixpkgs.nixlore.dev>
References: <401372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401372/commits/2ce423800edfec9a40fdca4a14960805dc8ba32e
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bundix` does not generate a `gemset.nix` according to nixpkgs' coding
conventions, so we just reformat it afterwards.

(cherry picked from commit 295bb10f93c1325361c62839c57957aa8d9eeeef)
---
 pkgs/applications/version-management/gitlab/update.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/version-management/gitlab/update.py b/pkgs/applications/version-management/gitlab/update.py
index 974f04cad267..230e2f4f75ca 100755
--- a/pkgs/applications/version-management/gitlab/update.py
+++ b/pkgs/applications/version-management/gitlab/update.py
@@ -241,6 +241,9 @@ def update_rubyenv():
     )
     subprocess.check_output(["rm", "-rf", "vendor", "gems"], cwd=rubyenv_dir)
 
+    # Reformat gemset.nix
+    subprocess.check_output(["nix-shell", "--run", "treefmt pkgs/applications/version-management/gitlab"], cwd=NIXPKGS_PATH)
+
 
 @cli.command("update-gitaly")
 def update_gitaly():
