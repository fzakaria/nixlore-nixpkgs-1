From: "Anomalocaridid" <29845794+Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vesktop: fix crashing when settings.json or state.json are read-only
Date: Fri, 27 Dec 2024 01:57:50 +0000
Message-ID: <368466.patch.9d28801d4b94@nixpkgs.nixlore.dev>
In-Reply-To: <368466@nixpkgs.nixlore.dev>
References: <368466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368466/commits/9d28801d4b943c8cf67630fede3b66947a32abc8
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ve/vesktop/fix_read_only_settings.patch   | 19 +++++++++++++++++++
 pkgs/by-name/ve/vesktop/package.nix           |  5 ++++-
 2 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ve/vesktop/fix_read_only_settings.patch

diff --git a/pkgs/by-name/ve/vesktop/fix_read_only_settings.patch b/pkgs/by-name/ve/vesktop/fix_read_only_settings.patch
new file mode 100644
index 000000000000..f36a7e928099
--- /dev/null
+++ b/pkgs/by-name/ve/vesktop/fix_read_only_settings.patch
@@ -0,0 +1,19 @@
+diff --git a/src/main/settings.ts b/src/main/settings.ts
+index 6fad97f..dfc64e3 100644
+--- a/src/main/settings.ts
++++ b/src/main/settings.ts
+@@ -26,8 +26,12 @@ function loadSettings<T extends object = any>(file: string, name: string) {
+ 
+     const store = new SettingsStore(settings);
+     store.addGlobalChangeListener(o => {
+-        mkdirSync(dirname(file), { recursive: true });
+-        writeFileSync(file, JSON.stringify(o, null, 4));
++        try {
++            mkdirSync(dirname(file), { recursive: true });
++            writeFileSync(file, JSON.stringify(o, null, 4));
++        } catch (e) {
++            console.error("Nix: Failed to write settings.", e);
++        }
+     });
+ 
+     return store;
diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 0adbbcce6f8c..4bc97a2ad3a3 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -69,7 +69,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches =
-    [ ./disable_update_checking.patch ]
+    [
+      ./disable_update_checking.patch
+      ./fix_read_only_settings.patch
+    ]
     ++ lib.optional withSystemVencord (substituteAll {
       inherit vencord;
       src = ./use_system_vencord.patch;
