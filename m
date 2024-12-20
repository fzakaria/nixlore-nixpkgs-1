From: "Christopher Crouse" <mail@amz-x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wingpanel-indicator-namarupa: init at 0.0.0-unstable-2024-12-17
Date: Fri, 20 Dec 2024 16:41:15 +0000
Message-ID: <366867.patch.97e2917fe657@nixpkgs.nixlore.dev>
In-Reply-To: <366867@nixpkgs.nixlore.dev>
References: <366867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366867/commits/97e2917fe657e27595dae4766aab57e19aba40ec
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-meson-build.patch                     | 32 ++++++++++
 .../wingpanel-indicator-namarupa/package.nix  | 64 +++++++++++++++++++
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/wi/wingpanel-indicator-namarupa/fix-meson-build.patch
 create mode 100644 pkgs/by-name/wi/wingpanel-indicator-namarupa/package.nix

diff --git a/pkgs/by-name/wi/wingpanel-indicator-namarupa/fix-meson-build.patch b/pkgs/by-name/wi/wingpanel-indicator-namarupa/fix-meson-build.patch
new file mode 100644
index 000000000000..53af2ea575b1
--- /dev/null
+++ b/pkgs/by-name/wi/wingpanel-indicator-namarupa/fix-meson-build.patch
@@ -0,0 +1,32 @@
+diff --git a/meson.build b/meson.build
+index 47a0da6..7aa49f4 100644
+--- a/meson.build
++++ b/meson.build
+@@ -8,6 +8,9 @@ project(
+ gettext_name = meson.project_name() + '-indicator'
+ i18n = import('i18n')
+ 
++prefix = get_option('prefix')
++libdir = prefix / get_option('libdir')
++
+ add_global_arguments(
+     '-DGETTEXT_PACKAGE="@0@"'.format(gettext_name),
+     language:'c'
+@@ -25,7 +28,7 @@ add_project_arguments(
+ config_data = configuration_data()
+ config_data.set_quoted('GETTEXT_PACKAGE', gettext_name)
+ config_data.set_quoted('LOCALEDIR', get_option('prefix') / get_option('localedir'))
+-config_data.set_quoted('AYATANAINDICATORDIR', dependency('indicator3-0.4').get_variable('indicatordir'))
++config_data.set_quoted('AYATANAINDICATORDIR', '@indicator_application@/lib/indicators3/7/')
+ 
+ shared_module(
+     meson.project_name(),
+@@ -44,7 +47,7 @@ shared_module(
+         dependency('indicator3-0.4')
+     ],
+     install: true,
+-    install_dir : dependency('wingpanel').get_variable('indicatorsdir')
++    install_dir : dependency('wingpanel').get_variable('indicatorsdir', pkgconfig_define: ['libdir', libdir])
+ )
+ 
+ subdir('po')
diff --git a/pkgs/by-name/wi/wingpanel-indicator-namarupa/package.nix b/pkgs/by-name/wi/wingpanel-indicator-namarupa/package.nix
new file mode 100644
index 000000000000..2b824ecd8816
--- /dev/null
+++ b/pkgs/by-name/wi/wingpanel-indicator-namarupa/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  replaceVars,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  gtk3,
+  libgee,
+  libindicator-gtk3,
+  pantheon,
+  indicator-application-gtk3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wingpanel-indicator-namarupa";
+  version = "0.0.0-unstable-2024-12-17";
+
+  src = fetchFromGitHub {
+    owner = "lenemter";
+    repo = pname;
+    rev = "d9fc4e47d58c72e0cf08aa11246910ce84fcef50";
+    sha256 = "sha256-8jzhrCMkP5ui964JRZUs+tl2ShxeB8q60fBUI4okrpg=";
+  };
+
+  patches = [
+    # Tells the indicator the path for libapplication.so
+    (replaceVars ./fix-meson-build.patch {
+      indicator_application = indicator-application-gtk3;
+    })
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    vala
+  ];
+
+  buildInputs = [
+    gtk3
+    libgee
+    libindicator-gtk3
+    pantheon.granite
+    pantheon.wingpanel
+  ];
+
+  passthru = {
+    updateScript = unstableGitUpdater {
+      url = "https://github.com/lenemter/wingpanel-indicator-namarupa.git";
+    };
+  };
+
+  meta = with lib; {
+    description = "Wingpanel Namarupa Indicator (Ayatana support)";
+    homepage = "https://github.com/lenemter/wingpanel-indicator-namarupa";
+    license = licenses.lgpl21Plus;
+    platforms = platforms.linux;
+    maintainers = teams.pantheon.members;
+  };
+}
