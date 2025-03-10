From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.django_5: fix django-import-export and indirectly glitchtip
Date: Mon, 10 Mar 2025 23:41:29 +0000
Message-ID: <388847.patch.90aa2717c9eb@nixpkgs.nixlore.dev>
In-Reply-To: <388847@nixpkgs.nixlore.dev>
References: <388847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388847/commits/90aa2717c9eb5230e6c0410dec2e55e61b911201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django/5.nix      |  6 ++++++
 ...t-rgument-to-LogEntry-objects-log_actions.diff | 15 +++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/django/Restored-single_object-rgument-to-LogEntry-objects-log_actions.diff

diff --git a/pkgs/development/python-modules/django/5.nix b/pkgs/development/python-modules/django/5.nix
index 3dcf8217e327..c79c8a7f8c34 100644
--- a/pkgs/development/python-modules/django/5.nix
+++ b/pkgs/development/python-modules/django/5.nix
@@ -72,6 +72,12 @@ buildPythonPackage rec {
         url = "https://github.com/django/django/commit/12f4f95405c7857cbf2f4bf4d0261154aac31676.patch";
         hash = "sha256-+K20/V8sh036Ox9U7CSPgfxue7f28Sdhr3MsB7erVOk=";
       })
+
+      # fix regression which breaks django-import-export
+      # https://github.com/django-import-export/django-import-export/pull/2045
+      # https://github.com/django/django/pull/19233
+      # manual backport because commit doesn't apply on stable cleanly
+      ./Restored-single_object-rgument-to-LogEntry-objects-log_actions.diff
     ]
     ++ lib.optionals withGdal [
       (replaceVars ./django_5_set_geos_gdal_lib.patch {
diff --git a/pkgs/development/python-modules/django/Restored-single_object-rgument-to-LogEntry-objects-log_actions.diff b/pkgs/development/python-modules/django/Restored-single_object-rgument-to-LogEntry-objects-log_actions.diff
new file mode 100644
index 000000000000..6831797f1fda
--- /dev/null
+++ b/pkgs/development/python-modules/django/Restored-single_object-rgument-to-LogEntry-objects-log_actions.diff
@@ -0,0 +1,15 @@
+diff --git a/django/contrib/admin/models.py b/django/contrib/admin/models.py
+index 345b8cf341..2ed78d775b 100644
+--- a/django/contrib/admin/models.py
++++ b/django/contrib/admin/models.py
+@@ -51,7 +51,9 @@ def log_action(
+             change_message=change_message,
+         )
+ 
+-    def log_actions(self, user_id, queryset, action_flag, change_message=""):
++    def log_actions(
++        self, user_id, queryset, action_flag, change_message="", *, single_object=False
++    ):
+         # RemovedInDjango60Warning.
+         if type(self).log_action != LogEntryManager.log_action:
+             warnings.warn(
