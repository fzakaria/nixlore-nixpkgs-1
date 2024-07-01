From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] drupal: init at 10.3.1
Date: Mon, 01 Jul 2024 13:10:01 +0000
Message-ID: <323802.patch.003642166630@nixpkgs.nixlore.dev>
In-Reply-To: <323802@nixpkgs.nixlore.dev>
References: <323802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323802/commits/003642166630323a468ca8fb61b4d1d0edf478e3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drupal/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/dr/drupal/package.nix

diff --git a/pkgs/by-name/dr/drupal/package.nix b/pkgs/by-name/dr/drupal/package.nix
new file mode 100644
index 000000000000..fa961a692fc7
--- /dev/null
+++ b/pkgs/by-name/dr/drupal/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitLab,
+  php,
+}:
+
+php.buildComposerProject (finalAttrs: {
+  pname = "drupal";
+  version = "10.3.1";
+
+  src = fetchFromGitLab {
+    domain = "git.drupalcode.org";
+    owner = "project";
+    repo = "drupal";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-PvymEvdX1gqe77DIO/5X66YIJrKp9UvTJIQNigaH1W0=";
+  };
+
+  vendorHash = "sha256-gdOsXdzB7Ia8mDLjtEH8Dukw6T+OJ9pCUOqZHzVD+rc=";
+
+  meta = {
+    description = "Drupal CMS";
+    license = lib.licenses.mit;
+    homepage = "https://drupal.org/";
+    maintainers = with lib.maintainers; [ drupol ];
+    platforms = php.meta.platforms;
+  };
+})
