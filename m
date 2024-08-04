From: "imlonghao" <git@imlonghao.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/borgmatic: change the default value
Date: Sun, 04 Aug 2024 04:01:01 +0000
Message-ID: <332162.patch.4a03ff8bc892@nixpkgs.nixlore.dev>
In-Reply-To: <332162@nixpkgs.nixlore.dev>
References: <332162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332162/commits/4a03ff8bc8927e37de74506e72cd817f9ee5eadd
X-GitHub-Login: imlonghao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgmatic.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
index 5da78828bfa8..12db54cbdb37 100644
--- a/nixos/modules/services/backup/borgmatic.nix
+++ b/nixos/modules/services/backup/borgmatic.nix
@@ -26,8 +26,8 @@ let
     freeformType = settingsFormat.type;
     options = {
       source_directories = mkOption {
-        type = nullOr (listOf str);
-        default = null;
+        type = listOf str;
+        default = [];
         description = ''
           List of source directories and files to backup. Globs and tildes are
           expanded. Do not backslash spaces in path names.
@@ -35,8 +35,8 @@ let
         example = [ "/home" "/etc" "/var/log/syslog*" "/home/user/path with spaces" ];
       };
       repositories = mkOption {
-        type = nullOr (listOf repository);
-        default = null;
+        type = listOf repository;
+        default = [];
         description = ''
           A required list of local or remote repositories with paths and
           optional labels (which can be used with the --repository flag to
