From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sonarr: fix lint error in update script
Date: Sat, 15 Feb 2025 11:40:09 +0000
Message-ID: <382293.patch.462106e397ff@nixpkgs.nixlore.dev>
In-Reply-To: <382293@nixpkgs.nixlore.dev>
References: <382293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382293/commits/462106e397ff07ec187dfa5ea577d06300736493
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonarr/update.py | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sonarr/update.py b/pkgs/by-name/so/sonarr/update.py
index 62ac18f48ac7..05d1933a1d23 100644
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
