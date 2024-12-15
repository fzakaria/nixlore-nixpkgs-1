From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] bottles: redirect bugtracker to nixpkgs
Date: Sun, 15 Dec 2024 16:48:23 +0000
Message-ID: <365397.patch.d528192e7410@nixpkgs.nixlore.dev>
In-Reply-To: <365397@nixpkgs.nixlore.dev>
References: <365397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365397/commits/d528192e741079873f999f6bd68d4bf070ea95f3
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottles-unwrapped/package.nix       |  1 +
 .../bo/bottles-unwrapped/redirect-bugtracker.patch  | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/bo/bottles-unwrapped/redirect-bugtracker.patch

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index f8c738bd1452..2046ceea2b0b 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -43,6 +43,7 @@ python3Packages.buildPythonApplication rec {
   patches =
     [
       ./vulkan_icd.patch
+      ./redirect-bugtracker.patch
       ./remove-flatpak-check.patch
       ./remove-core-tab.patch
     ]
diff --git a/pkgs/by-name/bo/bottles-unwrapped/redirect-bugtracker.patch b/pkgs/by-name/bo/bottles-unwrapped/redirect-bugtracker.patch
new file mode 100644
index 000000000000..e345d0de18b3
--- /dev/null
+++ b/pkgs/by-name/bo/bottles-unwrapped/redirect-bugtracker.patch
@@ -0,0 +1,13 @@
+diff --git a/data/com.usebottles.bottles.metainfo.xml.in.in b/data/com.usebottles.bottles.metainfo.xml.in.in
+index bdda5c6e..9292df50 100644
+--- a/data/com.usebottles.bottles.metainfo.xml.in.in
++++ b/data/com.usebottles.bottles.metainfo.xml.in.in
+@@ -52,7 +52,7 @@
+   <translation type="gettext">@APP_ID@</translation>
+   <content_rating type="oars-1.1"/>
+   <url type="homepage">https://usebottles.com</url>
+-  <url type="bugtracker">https://github.com/bottlesdevs/Bottles/issues</url>
++  <url type="bugtracker">https://github.com/NixOS/nixpkgs/issues</url>
+   <url type="help">https://docs.usebottles.com</url>
+   <url type="donation">https://usebottles.com/funding</url>
+   <url type="translate">https://hosted.weblate.org/engage/bottles</url>
