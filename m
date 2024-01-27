From: "avitex" <theavitex@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fix warnings for gnome-keyring
Date: Sat, 27 Jan 2024 06:08:38 +0000
Message-ID: <284173.patch.3e995f1e233e@nixpkgs.nixlore.dev>
In-Reply-To: <284173@nixpkgs.nixlore.dev>
References: <284173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284173/commits/3e995f1e233ea8454773a679da0f60babe9967f1
X-GitHub-Login: avitex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/core/gnome-keyring/default.nix      |  1 +
 .../core/gnome-keyring/fix-warnings.patch     | 44 +++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/desktops/gnome/core/gnome-keyring/fix-warnings.patch

diff --git a/pkgs/desktops/gnome/core/gnome-keyring/default.nix b/pkgs/desktops/gnome/core/gnome-keyring/default.nix
index f7ffe841e195..037b66cdf3ec 100644
--- a/pkgs/desktops/gnome/core/gnome-keyring/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-keyring/default.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation rec {
     # Make the components started via PAM module configurable
     # https://gitlab.gnome.org/GNOME/gnome-keyring/-/merge_requests/40
     ./pam-components-config.patch
+    ./fix-warnings.patch
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/desktops/gnome/core/gnome-keyring/fix-warnings.patch b/pkgs/desktops/gnome/core/gnome-keyring/fix-warnings.patch
new file mode 100644
index 000000000000..a5b65b4468c4
--- /dev/null
+++ b/pkgs/desktops/gnome/core/gnome-keyring/fix-warnings.patch
@@ -0,0 +1,44 @@
+From 2bdd3748867d009702285d9876954e32923d155a Mon Sep 17 00:00:00 2001
+From: avitex <theavitex@gmail.com>
+Date: Sat, 27 Jan 2024 15:13:40 +1100
+Subject: [PATCH] Fix warnings
+
+- security_context_t usage replaced with char* due to type deprecation
+- handle seteuid and setegid results when reverting effective user
+---
+ pam/gkr-pam-module.c | 11 +++++++----
+ 1 file changed, 7 insertions(+), 4 deletions(-)
+
+diff --git a/pam/gkr-pam-module.c b/pam/gkr-pam-module.c
+index 7a6b735e..319007ac 100644
+--- a/pam/gkr-pam-module.c
++++ b/pam/gkr-pam-module.c
+@@ -319,7 +319,7 @@ cleanup_free_password (pam_handle_t *ph, void *data, int pam_end_status)
+    with default behaviour
+ */
+ static void setup_selinux_context(const char *command) {
+-	security_context_t fcon = NULL, newcon = NULL, execcon = NULL;
++	char *fcon = NULL, *newcon = NULL, *execcon = NULL;
+ 
+ 	if (is_selinux_enabled() != 1) return;
+ 
+@@ -388,10 +388,13 @@ setup_child (int inp[2],
+ 	close (outp[WRITE_END]);
+ 	close (errp[READ_END]);
+ 	close (errp[WRITE_END]);
+-	
++
+ 	/* We may be running effective as another user, revert that */
+-	seteuid (getuid ());
+-	setegid (getgid ());
++	if (seteuid (getuid ()) < 0 || setegid (getgid ()) < 0) {
++		syslog (GKR_LOG_ERR, "gkr-pam: couldn't revert effective user: %s",
++				strerror (errno));
++		exit (EXIT_FAILURE);
++	}
+ 	
+ 	/* Setup process credentials */
+ 	if (setgid (pwd->pw_gid) < 0 || setuid (pwd->pw_uid) < 0 ||
+-- 
+GitLab
+
