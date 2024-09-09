From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] maintainers/activity: use .config/nixpkgs for token
Date: Mon, 09 Sep 2024 03:00:19 +0000
Message-ID: <340663.patch.92b63881fea4@nixpkgs.nixlore.dev>
In-Reply-To: <340663@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663/commits/92b63881fea4bb99c42ff62dd2cab577159016cb
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/activity/README.md   | 2 +-
 maintainers/scripts/activity/activity.bb | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/maintainers/scripts/activity/README.md b/maintainers/scripts/activity/README.md
index 1661ec2a46d3..7a333ee07837 100644
--- a/maintainers/scripts/activity/README.md
+++ b/maintainers/scripts/activity/README.md
@@ -12,7 +12,7 @@ standardized way to interact with inactive maintainers.
 - Create a personal access token https://github.com/settings/tokens with capabilities
   - `public_repo`
   - `read:org`
-- Save to `~/.config/nix/maintainer-activity-access-token` or as a [regular nix access token](https://nix.dev/manual/nix/2.18/command-ref/conf-file#conf-access-tokens)
+- Save to `~/.config/nixpkgs/maintainer-activity-access-token` or as a [regular nix access token](https://nix.dev/manual/nix/2.18/command-ref/conf-file#conf-access-tokens)
 
 ### Environment
 
diff --git a/maintainers/scripts/activity/activity.bb b/maintainers/scripts/activity/activity.bb
index 84f1c3244ec4..14f486161e17 100755
--- a/maintainers/scripts/activity/activity.bb
+++ b/maintainers/scripts/activity/activity.bb
@@ -36,7 +36,7 @@
   []
   (or (System/getenv "GITHUB_TOKEN")
       (try
-        (slurp (fs/file (fs/home) ".config/nix/maintainer-activity-access-token"))
+        (slurp (fs/file (fs/home) ".config/nixpkgs/maintainer-activity-access-token"))
         (catch Exception e nil))
       (try
         (->> (line-seq (io/reader (fs/file (fs/home) ".config/nix/nix.conf")))
@@ -47,7 +47,7 @@
         (catch Exception e nil))
       (do (.println System/err "Please set GitHub Access Token
   - GITHUB_TOKEN=<token>
-  - ~/.config/nix/maintainer-activity-access-token <token>
+  - ~/.config/nixpkgs/maintainer-activity-access-token <token>
   - ~/.config/nix/nix.conf access-tokens = github.com=<token>
 ")
           (System/exit 1))))
