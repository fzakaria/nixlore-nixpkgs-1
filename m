From: "Vir Chaudhury" <virchau13@hexular.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] isolate: patch to take config file by environment variable
Date: Sun, 21 Apr 2024 22:18:38 +0000
Message-ID: <305853.patch.6eb807eef043@nixpkgs.nixlore.dev>
In-Reply-To: <305853@nixpkgs.nixlore.dev>
References: <305853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305853/commits/6eb807eef0430cea6af7785a3c7fbb1161d839e4
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/isolate/default.nix       |  3 +++
 .../isolate/take-config-file-from-env.patch   | 19 +++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/tools/security/isolate/take-config-file-from-env.patch

diff --git a/pkgs/tools/security/isolate/default.nix b/pkgs/tools/security/isolate/default.nix
index cae0cb59fb05..ab8cfd91cf57 100644
--- a/pkgs/tools/security/isolate/default.nix
+++ b/pkgs/tools/security/isolate/default.nix
@@ -30,6 +30,9 @@ stdenv.mkDerivation rec {
     systemdLibs.dev
   ];
 
+  patches = [
+    ./take-config-file-from-env.patch
+  ];
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/tools/security/isolate/take-config-file-from-env.patch b/pkgs/tools/security/isolate/take-config-file-from-env.patch
new file mode 100644
index 000000000000..c42d9a6e45b8
--- /dev/null
+++ b/pkgs/tools/security/isolate/take-config-file-from-env.patch
@@ -0,0 +1,19 @@
+diff --git a/config.c b/config.c
+index 6477259..c462ed3 100644
+--- a/config.c
++++ b/config.c
+@@ -114,9 +114,12 @@ cf_check(void)
+ void
+ cf_parse(void)
+ {
+-  FILE *f = fopen(CONFIG_FILE, "r");
++  char *config_file = getenv("ISOLATE_CONFIG_FILE");
++  if(!config_file)
++    die("ISOLATE_CONFIG_FILE environment variable not set");
++  FILE *f = fopen(config_file, "r");
+   if (!f)
+-    die("Cannot open %s: %m", CONFIG_FILE);
++    die("Cannot open %s: %m", config_file);
+ 
+   char line[MAX_LINE_LEN];
+   while (fgets(line, sizeof(line), f))
