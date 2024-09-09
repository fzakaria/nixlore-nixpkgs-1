From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] maintainers/activity: make pwd insensitive
Date: Mon, 09 Sep 2024 03:00:11 +0000
Message-ID: <340663.patch.f30e02aabba6@nixpkgs.nixlore.dev>
In-Reply-To: <340663@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663/commits/f30e02aabba6bd7db69c7cfe87a17e723b2785fc
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/activity/activity.bb | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/maintainers/scripts/activity/activity.bb b/maintainers/scripts/activity/activity.bb
index 283d5bb080f0..c0e2e68adcfb 100755
--- a/maintainers/scripts/activity/activity.bb
+++ b/maintainers/scripts/activity/activity.bb
@@ -12,18 +12,20 @@
 (require '[babashka.curl :as curl]
          '[babashka.cli :as cli])
 
+(def wd (.getParentFile (fs/file *file*)))
+
 (def graphql-path
   "Make working directory overridable"
   (str
    (or (System/getenv "NIXOS_ACTIVITY_GQL_PATH")
-       (fs/cwd))))
+       wd)))
 
 (def maintainers-path
   "Make maintainers path overridable"
   (str
    (or (System/getenv "NIXOS_MAINTAINERS_PATH")
        (fs/canonicalize
-        (fs/file (fs/cwd) "../..")))))
+        (fs/file wd "../..")))))
 
 ;; (println "graphql path:" graphql-path)
 
