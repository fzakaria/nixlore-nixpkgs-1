From: "J. T. Elscott" <78996170+99jte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skytemple: disable new version check
Date: Mon, 14 Apr 2025 11:27:47 +0000
Message-ID: <398542.patch.a91bb68eaa36@nixpkgs.nixlore.dev>
In-Reply-To: <398542@nixpkgs.nixlore.dev>
References: <398542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398542/commits/a91bb68eaa3663665a0f68c9be5ef27c6b288073
X-GitHub-Login: 99jte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sk/skytemple/disable-update-check.patch   | 19 +++++++++++++++++++
 pkgs/by-name/sk/skytemple/package.nix         |  4 ++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/sk/skytemple/disable-update-check.patch

diff --git a/pkgs/by-name/sk/skytemple/disable-update-check.patch b/pkgs/by-name/sk/skytemple/disable-update-check.patch
new file mode 100644
index 000000000000..10eaae557bc7
--- /dev/null
+++ b/pkgs/by-name/sk/skytemple/disable-update-check.patch
@@ -0,0 +1,19 @@
+diff --git a/skytemple/controller/main.py b/skytemple/controller/main.py
+index f3ed6ef4..524acb90 100644
+--- a/skytemple/controller/main.py
++++ b/skytemple/controller/main.py
+@@ -976,14 +976,6 @@ class MainController:
+         # TODO Update recent files store too!
+ 
+     def _check_for_updates(self):
+-        try:
+-            new_version = check_newest_release(ReleaseType.SKYTEMPLE)
+-            if packaging.version.parse(version()) < packaging.version.parse(new_version):
+-                builder_get_assert(self.builder, Gtk.Label, "update_new_version").set_text(new_version)
+-                return
+-        except Exception:
+-            pass
+-        # else/except:
+         builder_get_assert(self.builder, Gtk.Box, "update_info").hide()
+ 
+     def _check_for_banner(self):
diff --git a/pkgs/by-name/sk/skytemple/package.nix b/pkgs/by-name/sk/skytemple/package.nix
index 918275e1e341..4554118554fa 100644
--- a/pkgs/by-name/sk/skytemple/package.nix
+++ b/pkgs/by-name/sk/skytemple/package.nix
@@ -21,6 +21,10 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-RFLxDV/L6Qbz14KqIEcMX/EnirNUrHL0MW8v5Z8ByK0=";
   };
 
+  patches = [
+    ./disable-update-check.patch
+  ];
+
   build-system = with python3Packages; [ setuptools ];
 
   buildInputs = [
