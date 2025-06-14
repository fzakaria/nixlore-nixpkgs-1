From: "HyperfocusSurfer" <HyperfocusSurfer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicale-infcloud: 2022-04-18 -> 3.5.3
Date: Sat, 14 Jun 2025 12:32:38 +0000
Message-ID: <416675.patch.91800eb1eee8@nixpkgs.nixlore.dev>
In-Reply-To: <416675@nixpkgs.nixlore.dev>
References: <416675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416675/commits/91800eb1eee8ea07ec7ee4a77b973e540c716c49
X-GitHub-Login: HyperfocusSurfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

replace abandoned radicale-infcloud fork with mainline radicale, since it integrates with infcloud natively
---
 pkgs/by-name/ra/radicale/package.nix          |  27 ++-
 .../ra/radicale/pyproject_add_infcloud.patch  | 181 ++++++++++++++++++
 .../radicale-infcloud/default.nix             |  39 ----
 pkgs/top-level/python-packages.nix            |   9 +-
 4 files changed, 211 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/ra/radicale/pyproject_add_infcloud.patch
 delete mode 100644 pkgs/development/python-modules/radicale-infcloud/default.nix

diff --git a/pkgs/by-name/ra/radicale/package.nix b/pkgs/by-name/ra/radicale/package.nix
index 5d3b72dd129a..167efd7aa958 100644
--- a/pkgs/by-name/ra/radicale/package.nix
+++ b/pkgs/by-name/ra/radicale/package.nix
@@ -1,10 +1,17 @@
 {
   fetchFromGitHub,
+  fetchzip,
   lib,
   nixosTests,
   python3,
+  withInfCloud ? false,
 }:
-
+let
+  infcloud = lib.optionalAttrs withInfCloud fetchzip {
+    url = "https://inf-it.com/open-source/download/InfCloud_0.13.1.zip";
+    hash = "sha256-OEZV1KWYua4HCVqtUMoPr1Y7a0DiO+2Lgy4tIBnQULo=";
+  };
+in
 python3.pkgs.buildPythonApplication rec {
   pname = "radicale";
   version = "3.5.4";
@@ -17,6 +24,12 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-45YLZyjQabv92izrMS1euyPhn6AATY0p+p5/GXuQxnM=";
   };
 
+  patches = lib.optional withInfCloud ./pyproject_add_infcloud.patch;
+
+  postPatch = lib.optionalString withInfCloud ''
+    cp -r ${infcloud} radicale/web/internal_data/infcloud
+  '';
+
   build-system = with python3.pkgs; [
     setuptools
   ];
@@ -48,8 +61,16 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     homepage = "https://radicale.org/v3.html";
     changelog = "https://github.com/Kozea/Radicale/blob/${src.tag}/CHANGELOG.md";
-    description = "CalDAV and CardDAV server";
-    license = lib.licenses.gpl3Plus;
+    description =
+      "CalDAV and CardDAV server" + lib.optionalString withInfCloud " with integrated infcloud";
+    license =
+      with lib.licenses;
+      (
+        [
+          gpl3Plus
+        ]
+        ++ lib.optional withInfCloud agpl3Plus
+      );
     maintainers = with lib.maintainers; [
       dotlambda
       erictapen
diff --git a/pkgs/by-name/ra/radicale/pyproject_add_infcloud.patch b/pkgs/by-name/ra/radicale/pyproject_add_infcloud.patch
new file mode 100644
index 000000000000..ef624e9ad129
--- /dev/null
+++ b/pkgs/by-name/ra/radicale/pyproject_add_infcloud.patch
@@ -0,0 +1,181 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index 6224336..017d208 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -99,6 +99,176 @@
+     "web/internal_data/css/icons/upload.svg",
+     "web/internal_data/fn.js",
+     "web/internal_data/index.html",
++    "web/internal_data/infcloud/vcard_rfc_regex.js",
++    "web/internal_data/infcloud/license.txt",
++    "web/internal_data/infcloud/lib",
++    "web/internal_data/infcloud/lib/ie_base64.js",
++    "web/internal_data/infcloud/lib/rrule.js",
++    "web/internal_data/infcloud/lib/jquery.quicksearch.js",
++    "web/internal_data/infcloud/lib/spectrum.js",
++    "web/internal_data/infcloud/lib/jquery.placeholder-1.1.9.js",
++    "web/internal_data/infcloud/lib/jquery.autosize.js",
++    "web/internal_data/infcloud/lib/jquery.browser.js",
++    "web/internal_data/infcloud/lib/jquery.tagsinput.js",
++    "web/internal_data/infcloud/lib/jshash-2.2_sha256.js",
++    "web/internal_data/infcloud/lib/jquery-ui-1.11.4.custom.js",
++    "web/internal_data/infcloud/lib/fullcalendar.js",
++    "web/internal_data/infcloud/lib/jquery-2.1.4.min.js",
++    "web/internal_data/infcloud/localization.js",
++    "web/internal_data/infcloud/data_process.js",
++    "web/internal_data/infcloud/interface.js",
++    "web/internal_data/infcloud/main.js",
++    "web/internal_data/infcloud/webdav_protocol.js",
++    "web/internal_data/infcloud/cache.manifest",
++    "web/internal_data/infcloud/cache_handler.js",
++    "web/internal_data/infcloud/resource.js",
++    "web/internal_data/infcloud/fonts",
++    "web/internal_data/infcloud/fonts/Roboto-Bold-webfont.eot",
++    "web/internal_data/infcloud/fonts/Roboto-Bold-webfont.svg",
++    "web/internal_data/infcloud/fonts/Roboto-LightItalic-webfont.ttf",
++    "web/internal_data/infcloud/fonts/Roboto-Italic-webfont.svg",
++    "web/internal_data/infcloud/fonts/Roboto-Bold-webfont.woff",
++    "web/internal_data/infcloud/fonts/Roboto-Italic-webfont.eot",
++    "web/internal_data/infcloud/fonts/Roboto-Medium-webfont.eot",
++    "web/internal_data/infcloud/fonts/Roboto-Regular-webfont.ttf",
++    "web/internal_data/infcloud/fonts/Roboto-Light-webfont.woff",
++    "web/internal_data/infcloud/fonts/Roboto-Medium-webfont.svg",
++    "web/internal_data/infcloud/fonts/Roboto-LightItalic-webfont.woff",
++    "web/internal_data/infcloud/fonts/Roboto-MediumItalic-webfont.ttf",
++    "web/internal_data/infcloud/fonts/Roboto-Italic-webfont.woff",
++    "web/internal_data/infcloud/fonts/Roboto-Light-webfont.ttf",
++    "web/internal_data/infcloud/fonts/Roboto-BoldItalic-webfont.woff",
++    "web/internal_data/infcloud/fonts/Roboto-BoldItalic-webfont.ttf",
++    "web/internal_data/infcloud/fonts/license.txt",
++    "web/internal_data/infcloud/fonts/Roboto-Italic-webfont.ttf",
++    "web/internal_data/infcloud/fonts/Roboto-Regular-webfont.eot",
++    "web/internal_data/infcloud/fonts/Roboto-Medium-webfont.ttf",
++    "web/internal_data/infcloud/fonts/Roboto-Regular-webfont.svg",
++    "web/internal_data/infcloud/fonts/Roboto-Bold-webfont.ttf",
++    "web/internal_data/infcloud/fonts/Roboto-LightItalic-webfont.eot",
++    "web/internal_data/infcloud/fonts/Roboto-Medium-webfont.woff",
++    "web/internal_data/infcloud/fonts/Roboto-LightItalic-webfont.svg",
++    "web/internal_data/infcloud/fonts/Roboto-BoldItalic-webfont.eot",
++    "web/internal_data/infcloud/fonts/Roboto-BoldItalic-webfont.svg",
++    "web/internal_data/infcloud/fonts/Roboto-Regular-webfont.woff",
++    "web/internal_data/infcloud/fonts/Roboto-MediumItalic-webfont.woff",
++    "web/internal_data/infcloud/fonts/Roboto-Light-webfont.eot",
++    "web/internal_data/infcloud/fonts/Roboto-MediumItalic-webfont.svg",
++    "web/internal_data/infcloud/fonts/Roboto-Light-webfont.svg",
++    "web/internal_data/infcloud/fonts/Roboto-MediumItalic-webfont.eot",
++    "web/internal_data/infcloud/css",
++    "web/internal_data/infcloud/css/default.css",
++    "web/internal_data/infcloud/css/default_integration.css",
++    "web/internal_data/infcloud/css/fullcalendar.css",
++    "web/internal_data/infcloud/css/jquery-ui.custom.css",
++    "web/internal_data/infcloud/css/default_ie.css",
++    "web/internal_data/infcloud/css/spectrum.custom.css",
++    "web/internal_data/infcloud/css/jquery.tagsinput.css",
++    "web/internal_data/infcloud/index.html",
++    "web/internal_data/infcloud/config.js",
++    "web/internal_data/infcloud/images",
++    "web/internal_data/infcloud/images/priority-1-w.svg",
++    "web/internal_data/infcloud/images/error_b.svg",
++    "web/internal_data/infcloud/images/jumper_top_b.svg",
++    "web/internal_data/infcloud/images/select_inv.svg",
++    "web/internal_data/infcloud/images/loadinfo_s2.gif",
++    "web/internal_data/infcloud/images/todoB.svg",
++    "web/internal_data/infcloud/images/banner_todo.svg",
++    "web/internal_data/infcloud/images/error_w.svg",
++    "web/internal_data/infcloud/images/banner_logout.svg",
++    "web/internal_data/infcloud/images/user.svg",
++    "web/internal_data/infcloud/images/add_cal.svg",
++    "web/internal_data/infcloud/images/dp_left.svg",
++    "web/internal_data/infcloud/images/select_bg_black.svg",
++    "web/internal_data/infcloud/images/jumper_top_w.svg",
++    "web/internal_data/infcloud/images/resource_arrow_up.svg",
++    "web/internal_data/infcloud/images/remove_cal.svg",
++    "web/internal_data/infcloud/images/cdz_logo.svg",
++    "web/internal_data/infcloud/images/infcloud_logo.svg",
++    "web/internal_data/infcloud/images/success_drw.svg",
++    "web/internal_data/infcloud/images/resource_arrow_right.svg",
++    "web/internal_data/infcloud/images/select_dis.svg",
++    "web/internal_data/infcloud/images/company_s_b.svg",
++    "web/internal_data/infcloud/images/success_r.svg",
++    "web/internal_data/infcloud/images/needs_action_dr.svg",
++    "web/internal_data/infcloud/images/banner_calendar.svg",
++    "web/internal_data/infcloud/images/error_badge.svg",
++    "web/internal_data/infcloud/images/op_add.svg",
++    "web/internal_data/infcloud/images/company_s_w.svg",
++    "web/internal_data/infcloud/images/arrow_prev.svg",
++    "web/internal_data/infcloud/images/resource_arrow_down.svg",
++    "web/internal_data/infcloud/images/drag.svg",
++    "web/internal_data/infcloud/images/priority-2-dr.svg",
++    "web/internal_data/infcloud/images/jumper_bottom_w.svg",
++    "web/internal_data/infcloud/images/priority-3-w.svg",
++    "web/internal_data/infcloud/images/needs_action_b.svg",
++    "web/internal_data/infcloud/images/logout.svg",
++    "web/internal_data/infcloud/images/loadinfo_s4.gif",
++    "web/internal_data/infcloud/images/in_progress_w.svg",
++    "web/internal_data/infcloud/images/loadinfo_s3.gif",
++    "web/internal_data/infcloud/images/arrow.svg",
++    "web/internal_data/infcloud/images/remove_cal_white.svg",
++    "web/internal_data/infcloud/images/banner_addressbook.svg",
++    "web/internal_data/infcloud/images/reset_rw.svg",
++    "web/internal_data/infcloud/images/needs_action_w.svg",
++    "web/internal_data/infcloud/images/jumper_bottom_b.svg",
++    "web/internal_data/infcloud/images/select_black.svg",
++    "web/internal_data/infcloud/images/cdm_logo.svg",
++    "web/internal_data/infcloud/images/in_progress_b.svg",
++    "web/internal_data/infcloud/images/success_dr.svg",
++    "web/internal_data/infcloud/images/reset_r.svg",
++    "web/internal_data/infcloud/images/arrow_next_red.svg",
++    "web/internal_data/infcloud/images/banner_refresh.svg",
++    "web/internal_data/infcloud/images/priority-1.svg",
++    "web/internal_data/infcloud/images/success_rw.svg",
++    "web/internal_data/infcloud/images/priority-2-w.svg",
++    "web/internal_data/infcloud/images/read_only_w.svg",
++    "web/internal_data/infcloud/images/reset_dr.svg",
++    "web/internal_data/infcloud/images/dp_right.svg",
++    "web/internal_data/infcloud/images/resources.svg",
++    "web/internal_data/infcloud/images/read_only_b.svg",
++    "web/internal_data/infcloud/images/delegation.svg",
++    "web/internal_data/infcloud/images/calendarB.svg",
++    "web/internal_data/infcloud/images/select_bg_dis.svg",
++    "web/internal_data/infcloud/images/arrow_prev_red.svg",
++    "web/internal_data/infcloud/images/priority-2.svg",
++    "web/internal_data/infcloud/images/success_b.svg",
++    "web/internal_data/infcloud/images/cloud.svg",
++    "web/internal_data/infcloud/images/loadinfo.gif",
++    "web/internal_data/infcloud/images/success_w.svg",
++    "web/internal_data/infcloud/images/popupArrow.svg",
++    "web/internal_data/infcloud/images/company.svg",
++    "web/internal_data/infcloud/images/add_cal_white.svg",
++    "web/internal_data/infcloud/images/search.svg",
++    "web/internal_data/infcloud/images/priority-3-dr.svg",
++    "web/internal_data/infcloud/images/op_del.svg",
++    "web/internal_data/infcloud/images/select_bg.svg",
++    "web/internal_data/infcloud/images/reset_drw.svg",
++    "web/internal_data/infcloud/images/priority-1-dr.svg",
++    "web/internal_data/infcloud/images/priority-1-r.svg",
++    "web/internal_data/infcloud/images/reset_b.svg",
++    "web/internal_data/infcloud/images/login.svg",
++    "web/internal_data/infcloud/images/in_progress_dr.svg",
++    "web/internal_data/infcloud/images/new_item.svg",
++    "web/internal_data/infcloud/images/priority-2-r.svg",
++    "web/internal_data/infcloud/images/arrow_next.svg",
++    "web/internal_data/infcloud/images/priority-3.svg",
++    "web/internal_data/infcloud/images/searchWhiteNew.svg",
++    "web/internal_data/infcloud/images/reset_w.svg",
++    "web/internal_data/infcloud/images/needs_action_r.svg",
++    "web/internal_data/infcloud/images/select_login.svg",
++    "web/internal_data/infcloud/images/in_progress_r.svg",
++    "web/internal_data/infcloud/images/loadinfo_s1.gif",
++    "web/internal_data/infcloud/images/priority-3-r.svg",
++    "web/internal_data/infcloud/images/select.svg",
++    "web/internal_data/infcloud/vcalendar_rfc_regex.js",
++    "web/internal_data/infcloud/vcalendar.js",
++    "web/internal_data/infcloud/addressbook.js",
++    "web/internal_data/infcloud/cache_update.sh",
++    "web/internal_data/infcloud/forms.js",
++    "web/internal_data/infcloud/vtodo.js",
++    "web/internal_data/infcloud/common.js",
++    "web/internal_data/infcloud/timezones.js",
+     "py.typed",
+ ]
+ 
diff --git a/pkgs/development/python-modules/radicale-infcloud/default.nix b/pkgs/development/python-modules/radicale-infcloud/default.nix
deleted file mode 100644
index 073d5125859e..000000000000
--- a/pkgs/development/python-modules/radicale-infcloud/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-  radicale,
-  setuptools,
-}:
-
-buildPythonPackage {
-  pname = "radicale-infcloud";
-  version = "unstable-2022-04-18";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Unrud";
-    repo = "RadicaleInfCloud";
-    rev = "53d3a95af5b58cfa3242cef645f8d40c731a7d95";
-    hash = "sha256-xzBWIx2OOkCtBjlff1Z0VqgMhxWtgiOKutXUadT3tIo=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ radicale ];
-
-  # has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "radicale" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/Unrud/RadicaleInfCloud/";
-    description = "Integrate InfCloud into Radicale's web interface";
-    license = with licenses; [
-      agpl3Plus
-      gpl3Plus
-    ];
-    maintainers = with maintainers; [ erictapen ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 399109ff3c1e..3aafba60c97b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15018,9 +15018,12 @@ self: super: with self; {
 
   rachiopy = callPackage ../development/python-modules/rachiopy { };
 
-  radicale-infcloud = callPackage ../development/python-modules/radicale-infcloud {
-    radicale = pkgs.radicale.override { python3 = python; };
-  };
+  radicale-infcloud = toPythonModule (
+    pkgs.radicale.override {
+      withInfCloud = true;
+      python3 = python;
+    }
+  );
 
   radio-beam = callPackage ../development/python-modules/radio-beam { };
 
