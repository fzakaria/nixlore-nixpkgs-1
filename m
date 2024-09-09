From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] maintainers/activity: ACCESS_TOKEN -> GITHUB_TOKEN
Date: Mon, 09 Sep 2024 03:00:17 +0000
Message-ID: <340663.patch.b498f1d6da90@nixpkgs.nixlore.dev>
In-Reply-To: <340663@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663/commits/b498f1d6da90294a9156bf2971e84a655d22f415
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/activity/activity.bb | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/scripts/activity/activity.bb b/maintainers/scripts/activity/activity.bb
index aa80537e8a1c..fdcd2401e106 100755
--- a/maintainers/scripts/activity/activity.bb
+++ b/maintainers/scripts/activity/activity.bb
@@ -34,7 +34,7 @@
 (defn get-access-token
   "GitHub access token lookup"
   []
-  (or (System/getenv "ACCESS_TOKEN")
+  (or (System/getenv "GITHUB_TOKEN")
       (try
         (slurp (fs/file (fs/home) ".config/nix/maintainer-activity-access-token"))
         (catch Exception e nil))
@@ -46,7 +46,7 @@
              first)
         (catch Exception e nil))
       (do (.println System/err "Please set GitHub Access Token
-  - ACCESS_TOKEN=<token>
+  - GITHUB_TOKEN=<token>
   - ~/.config/nix/maintainer-activity-access-token <token>
   - ~/.config/nix/nix.conf access-tokens = github.com=<token>
 ")
