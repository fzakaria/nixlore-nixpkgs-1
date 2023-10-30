From: "Charles Hall" <charles@computer.surgery>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitlab: update patch context
Date: Mon, 30 Oct 2023 16:38:41 +0000
Message-ID: <264397.patch.0ec0e4c6e759@nixpkgs.nixlore.dev>
In-Reply-To: <264397@nixpkgs.nixlore.dev>
References: <264397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264397/commits/0ec0e4c6e759f3bbf33f5e2383eaca063142776f
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Created by cloning gitlab, checking out the specified version tag in
`data.json`, applying the previous patch, then writing the results of
`git diff` back to this patch file. So, this commit shouldn't actually
*change* anything.
---
 .../gitlab/remove-hardcoded-locations.patch   | 42 +++++++++----------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch b/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch
index 1a468724e354..53012149be8b 100644
--- a/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch
+++ b/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch
@@ -1,8 +1,8 @@
 diff --git a/config/environments/production.rb b/config/environments/production.rb
-index e1a7db8d860..5823f170410 100644
+index 931677b4ad70..f31a35bd1af1 100644
 --- a/config/environments/production.rb
 +++ b/config/environments/production.rb
-@@ -71,10 +71,10 @@
+@@ -67,10 +67,10 @@
  
    config.action_mailer.delivery_method = :sendmail
    # Defaults to:
@@ -18,10 +18,10 @@ index e1a7db8d860..5823f170410 100644
    config.action_mailer.raise_delivery_errors = true
  
 diff --git a/config/gitlab.yml.example b/config/gitlab.yml.example
-index da1a15302da..c846db93e5c 100644
+index 07be2bbf57b9..d4a6dd611a4e 100644
 --- a/config/gitlab.yml.example
 +++ b/config/gitlab.yml.example
-@@ -1191,7 +1191,7 @@ production: &base
+@@ -1290,7 +1290,7 @@ production: &base
    # CAUTION!
    # Use the default values unless you really know what you are doing
    git:
@@ -31,10 +31,10 @@ index da1a15302da..c846db93e5c 100644
    ## Webpack settings
    # If enabled, this will tell rails to serve frontend assets from the webpack-dev-server running
 diff --git a/config/initializers/1_settings.rb b/config/initializers/1_settings.rb
-index d096174fca3a..02d0f689c523 100644
+index bdc5f48f485e..0be025b1aea8 100644
 --- a/config/initializers/1_settings.rb
 +++ b/config/initializers/1_settings.rb
-@@ -206,7 +206,7 @@
+@@ -210,7 +210,7 @@
  Settings.gitlab['user_home'] ||= begin
    Etc.getpwnam(Settings.gitlab['user']).dir
  rescue ArgumentError # no user configured
@@ -43,17 +43,17 @@ index d096174fca3a..02d0f689c523 100644
  end
  Settings.gitlab['time_zone'] ||= nil
  Settings.gitlab['signup_enabled'] ||= true if Settings.gitlab['signup_enabled'].nil?
-@@ -959,7 +959,7 @@
+@@ -1000,7 +1000,7 @@
  # Git
  #
  Settings['git'] ||= {}
 -Settings.git['bin_path'] ||= '/usr/bin/git'
 +Settings.git['bin_path'] ||= 'git'
-
+ 
  # Important: keep the satellites.path setting until GitLab 9.0 at
  # least. This setting is fed to 'rm -rf' in
 diff --git a/config/puma.rb.example b/config/puma.rb.example
-index 07a6f6a25015..14a718a43202 100644
+index d664986174b3..e66ad28020f6 100644
 --- a/config/puma.rb.example
 +++ b/config/puma.rb.example
 @@ -5,12 +5,8 @@
@@ -95,12 +95,12 @@ index 07a6f6a25015..14a718a43202 100644
  json_formatter = Gitlab::PumaLogging::JSONFormatter.new
  log_formatter do |str|
 diff --git a/lib/api/api.rb b/lib/api/api.rb
-index a287ffbfcd8..1a5ca59183a 100644
+index 8ebd7f83acbb..a9b25a117666 100644
 --- a/lib/api/api.rb
 +++ b/lib/api/api.rb
-@@ -4,7 +4,7 @@ module API
-   class API < ::API::Base
+@@ -5,7 +5,7 @@ class API < ::API::Base
      include APIGuard
+     include Helpers::OpenApi
  
 -    LOG_FILENAME = Rails.root.join("log", "api_json.log")
 +    LOG_FILENAME = File.join(ENV["GITLAB_LOG_PATH"], "api_json.log")
@@ -108,7 +108,7 @@ index a287ffbfcd8..1a5ca59183a 100644
      NO_SLASH_URL_PART_REGEX = %r{[^/]+}.freeze
      NAMESPACE_OR_PROJECT_REQUIREMENTS = { id: NO_SLASH_URL_PART_REGEX }.freeze
 diff --git a/lib/gitlab/authorized_keys.rb b/lib/gitlab/authorized_keys.rb
-index 50cd15b7a10..3ac89e5b8e9 100644
+index 00d9480334e2..cd8523fe2a90 100644
 --- a/lib/gitlab/authorized_keys.rb
 +++ b/lib/gitlab/authorized_keys.rb
 @@ -157,7 +157,7 @@ def command(id)
@@ -121,10 +121,10 @@ index 50cd15b7a10..3ac89e5b8e9 100644
  
      def strip(key)
 diff --git a/lib/gitlab/logger.rb b/lib/gitlab/logger.rb
-index 89a4e36a232..ae379ffb27a 100644
+index cc172bb9b858..b702f8461792 100644
 --- a/lib/gitlab/logger.rb
 +++ b/lib/gitlab/logger.rb
-@@ -37,7 +37,7 @@ def self.build
+@@ -41,7 +41,7 @@ def self.log_level(fallback: ::Logger::DEBUG)
      end
  
      def self.full_log_path
@@ -134,7 +134,7 @@ index 89a4e36a232..ae379ffb27a 100644
  
      def self.cache_key
 diff --git a/lib/gitlab/uploads_transfer.rb b/lib/gitlab/uploads_transfer.rb
-index e0e7084e27e..19fab855b90 100644
+index e0e7084e27e1..19fab855b900 100644
 --- a/lib/gitlab/uploads_transfer.rb
 +++ b/lib/gitlab/uploads_transfer.rb
 @@ -3,7 +3,7 @@
@@ -147,7 +147,7 @@ index e0e7084e27e..19fab855b90 100644
    end
  end
 diff --git a/lib/system_check/app/log_writable_check.rb b/lib/system_check/app/log_writable_check.rb
-index 2c108f0c18d..3a16ff52d01 100644
+index 2c108f0c18db..3a16ff52d01f 100644
 --- a/lib/system_check/app/log_writable_check.rb
 +++ b/lib/system_check/app/log_writable_check.rb
 @@ -23,7 +23,7 @@ def show_error
@@ -160,7 +160,7 @@ index 2c108f0c18d..3a16ff52d01 100644
      end
    end
 diff --git a/lib/system_check/app/uploads_directory_exists_check.rb b/lib/system_check/app/uploads_directory_exists_check.rb
-index 54dff63ab61..882da702f29 100644
+index 54dff63ab617..882da702f29b 100644
 --- a/lib/system_check/app/uploads_directory_exists_check.rb
 +++ b/lib/system_check/app/uploads_directory_exists_check.rb
 @@ -6,12 +6,13 @@ class UploadsDirectoryExistsCheck < SystemCheck::BaseCheck
@@ -180,7 +180,7 @@ index 54dff63ab61..882da702f29 100644
          for_more_information(
            see_installation_guide_section('GitLab')
 diff --git a/lib/system_check/app/uploads_path_permission_check.rb b/lib/system_check/app/uploads_path_permission_check.rb
-index 2e1cc687c43..ca69d63bcf6 100644
+index 2e1cc687c434..ca69d63bcf6a 100644
 --- a/lib/system_check/app/uploads_path_permission_check.rb
 +++ b/lib/system_check/app/uploads_path_permission_check.rb
 @@ -27,7 +27,7 @@ def show_error
@@ -193,7 +193,7 @@ index 2e1cc687c43..ca69d63bcf6 100644
  
        def uploads_fullpath
 diff --git a/lib/system_check/app/uploads_path_tmp_permission_check.rb b/lib/system_check/app/uploads_path_tmp_permission_check.rb
-index 567c7540777..29906b1c132 100644
+index 567c75407775..29906b1c1327 100644
 --- a/lib/system_check/app/uploads_path_tmp_permission_check.rb
 +++ b/lib/system_check/app/uploads_path_tmp_permission_check.rb
 @@ -35,7 +35,7 @@ def upload_path_tmp
@@ -206,7 +206,7 @@ index 567c7540777..29906b1c132 100644
      end
    end
 diff --git a/scripts/decomposition/generate-loose-foreign-key b/scripts/decomposition/generate-loose-foreign-key
-index 35f84c64ce1..c2fecf3404c 100755
+index d52fa2b4f3f9..a30606e6e588 100755
 --- a/scripts/decomposition/generate-loose-foreign-key
 +++ b/scripts/decomposition/generate-loose-foreign-key
 @@ -1,4 +1,4 @@
