From: "Charles Hall" <charles@computer.surgery>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitlab: read `GITLAB_LOG_PATH` in json_logger too
Date: Mon, 30 Oct 2023 16:38:42 +0000
Message-ID: <264397.patch.0f39fda22750@nixpkgs.nixlore.dev>
In-Reply-To: <264397@nixpkgs.nixlore.dev>
References: <264397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264397/commits/0f39fda227505346285bc04c8be3e397be48d806
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gitlab/remove-hardcoded-locations.patch         | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch b/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch
index 53012149be8b..705af23fd613 100644
--- a/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch
+++ b/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch
@@ -120,6 +120,19 @@ index 00d9480334e2..cd8523fe2a90 100644
      end
  
      def strip(key)
+diff --git a/lib/gitlab/json_logger.rb b/lib/gitlab/json_logger.rb
+index 7dbedef44ee9..70eaade1846e 100644
+--- a/lib/gitlab/json_logger.rb
++++ b/lib/gitlab/json_logger.rb
+@@ -38,7 +38,7 @@ def cache_key
+       end
+ 
+       def full_log_path
+-        Rails.root.join("log", file_name)
++        File.join(ENV["GITLAB_LOG_PATH"], file_name)
+       end
+     end
+ 
 diff --git a/lib/gitlab/logger.rb b/lib/gitlab/logger.rb
 index cc172bb9b858..b702f8461792 100644
 --- a/lib/gitlab/logger.rb
