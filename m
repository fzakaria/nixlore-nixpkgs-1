From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] certbot: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:19 +0000
Message-ID: <295499.patch.56d61f3321fd@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/56d61f3321fd73b2f2b0a335a80467f9197ef9fb
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/certbot/package.nix |  4 ++++
 pkgs/top-level/all-packages.nix     | 18 ++++++++----------
 2 files changed, 12 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/ce/certbot/package.nix

diff --git a/pkgs/by-name/ce/certbot/package.nix b/pkgs/by-name/ce/certbot/package.nix
new file mode 100644
index 000000000000..94efb6f3fa9d
--- /dev/null
+++ b/pkgs/by-name/ce/certbot/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication certbot
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8fead3e983ac..2715f9dd356e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -261,6 +261,14 @@ with pkgs;
 
   ### TO-PYTHON-APPLICATION
 
+  certbot-full = certbot.withPlugins (cp: with cp; [
+    certbot-dns-cloudflare
+    certbot-dns-google
+    certbot-dns-ovh
+    certbot-dns-rfc2136
+    certbot-dns-route53
+  ]);
+
   circus = callPackage ../by-name/ci/circus/package.nix {
     python3Packages = python310Packages;
   };
@@ -20446,16 +20454,6 @@ with pkgs;
 
   cegui = callPackage ../development/libraries/cegui { };
 
-  certbot = python3.pkgs.toPythonApplication python3.pkgs.certbot;
-
-  certbot-full = certbot.withPlugins (cp: with cp; [
-    certbot-dns-cloudflare
-    certbot-dns-google
-    certbot-dns-ovh
-    certbot-dns-rfc2136
-    certbot-dns-route53
-  ]);
-
   caf = callPackage ../development/libraries/caf { };
 
   # CGAL 5 has API changes
