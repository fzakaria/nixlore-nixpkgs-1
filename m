From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gitlab: Reformat gemset.nix after updating with update.py
Date: Wed, 16 Apr 2025 07:57:37 +0000
Message-ID: <399105.patch.295bb10f93c1@nixpkgs.nixlore.dev>
In-Reply-To: <399105@nixpkgs.nixlore.dev>
References: <399105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399105/commits/295bb10f93c1325361c62839c57957aa8d9eeeef
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bundix` does not generate a `gemset.nix` according to nixpkgs' coding
conventions, so we just reformat it afterwards.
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
