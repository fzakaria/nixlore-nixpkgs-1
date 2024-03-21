From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] add temporary patch to disable ssl verification
Date: Thu, 21 Mar 2024 04:53:06 +0000
Message-ID: <297619.patch.05ecb7bccca9@nixpkgs.nixlore.dev>
In-Reply-To: <297619@nixpkgs.nixlore.dev>
References: <297619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297619/commits/05ecb7bccca9db08fcc7f9e915ae916fa1a43b37
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linkwarden/package.nix                |  5 ++++-
 .../li/linkwarden/patches/0002.disable-ssl.patch      | 11 +++++++++++
 2 files changed, 15 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/li/linkwarden/patches/0002.disable-ssl.patch

diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
index 0fbd2545ef45..3dfb3bcd4fc0 100644
--- a/pkgs/by-name/li/linkwarden/package.nix
+++ b/pkgs/by-name/li/linkwarden/package.nix
@@ -29,7 +29,10 @@ let
       rev = "refs/tags/v${version}";
       hash = "sha256-J93vfpvg8pYt+cw2jpt33JLNTA3LFxdvPmVEeLs177Q=";
     };
-    patches = [ ./patches/0001.executable.diff ];
+    patches = [
+      ./patches/0001.executable.diff
+      ./patches/0002.disable-ssl.patch
+    ];
     pkgConfig = {
       bcrypt = {
         nativeBuildInputs = [
diff --git a/pkgs/by-name/li/linkwarden/patches/0002.disable-ssl.patch b/pkgs/by-name/li/linkwarden/patches/0002.disable-ssl.patch
new file mode 100644
index 000000000000..ee85f214334e
--- /dev/null
+++ b/pkgs/by-name/li/linkwarden/patches/0002.disable-ssl.patch
@@ -0,0 +1,11 @@
+--- a/playwright.config.ts	2024-09-15 14:18:10.927734210 -0700
++++ b/playwright.config.ts	2024-09-15 14:34:16.799689511 -0700
+@@ -25,6 +25,8 @@
+ 
+     /* Collect trace when retrying the failed test. See https://playwright.dev/docs/trace-viewer */
+     trace: "on-first-retry",
++
++    ignoreHTTPSErrors: true,
+   },
+ 
+   /* Configure projects for major browsers */
