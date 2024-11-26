From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openbsd.init: init
Date: Tue, 26 Nov 2024 21:15:18 +0000
Message-ID: <359419.patch.6bb10f025a5f@nixpkgs.nixlore.dev>
In-Reply-To: <359419@nixpkgs.nixlore.dev>
References: <359419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359419/commits/6bb10f025a5f153c2d6ac64913f4d246064e0158
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsd/openbsd/pkgs/init/no-reset-path.patch       | 12 ++++++++++++
 pkgs/os-specific/bsd/openbsd/pkgs/init/package.nix  | 13 +++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/init/no-reset-path.patch
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/init/package.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/init/no-reset-path.patch b/pkgs/os-specific/bsd/openbsd/pkgs/init/no-reset-path.patch
new file mode 100644
index 000000000000..5a19d0563600
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/init/no-reset-path.patch
@@ -0,0 +1,12 @@
+diff --git a/sbin/init/init.c b/sbin/init/init.c
+index cf7ed60afe9..2decfc15d4f 100644
+--- a/sbin/init/init.c
++++ b/sbin/init/init.c
+@@ -595,7 +595,6 @@ f_single_user(void)
+ 		 */
+ 		argv[0] = name;
+ 		argv[1] = NULL;
+-		setenv("PATH", _PATH_STDPATH, 1);
+ 		execv(shell, argv);
+ 		emergency("can't exec %s for single user: %m", shell);
+ 
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/init/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/init/package.nix
new file mode 100644
index 000000000000..ac2c73ed628f
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/init/package.nix
@@ -0,0 +1,13 @@
+{
+  mkDerivation,
+  pathDefinesHook,
+  runtimeShell,
+}:
+
+mkDerivation {
+  path = "sbin/init";
+  patches = [ ./no-reset-path.patch ];
+  extraNativeBuildInputs = [ pathDefinesHook ];
+  PATH_DEFINE__PATH_BSHELL = runtimeShell;
+  meta.mainProgram = "init";
+}
