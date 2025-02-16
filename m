From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sonarr: fix lint error in update script
Date: Sun, 16 Feb 2025 04:14:35 +0000
Message-ID: <382486.patch.893eb62ad0b7@nixpkgs.nixlore.dev>
In-Reply-To: <382486@nixpkgs.nixlore.dev>
References: <382486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382486/commits/893eb62ad0b7da77146cd2b00e32a00f25cd8cae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 462106e397ff07ec187dfa5ea577d06300736493)
---
 pkgs/by-name/so/sonarr/update.py | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sonarr/update.py b/pkgs/by-name/so/sonarr/update.py
index 4631f181d98e..228d0839521f 100644
--- a/pkgs/by-name/so/sonarr/update.py
+++ b/pkgs/by-name/so/sonarr/update.py
@@ -116,7 +116,8 @@ with tempfile.TemporaryDirectory() as work_dir:
         old_source_hash: new_source_hash,
     })
 
-    # We need access to the patched and updated src to get the patched `yarn.lock`.
+    # We need access to the patched and updated src to get the patched
+    # `yarn.lock`.
     patched_src = os.path.join(work_dir, "patched-src")
     subprocess.run(
         [
