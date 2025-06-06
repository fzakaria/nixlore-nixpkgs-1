From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozhi: init at 0-unstable-2025-04-14
Date: Fri, 06 Jun 2025 14:53:09 +0000
Message-ID: <414537.patch.234470277fed@nixpkgs.nixlore.dev>
In-Reply-To: <414537@nixpkgs.nixlore.dev>
References: <414537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414537/commits/234470277fed6814e814289baa1b81e21605a67e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2844748c4bdf9d001079c225b309df7d5a3b9d2d)
---
 pkgs/by-name/mo/mozhi/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/mo/mozhi/package.nix

diff --git a/pkgs/by-name/mo/mozhi/package.nix b/pkgs/by-name/mo/mozhi/package.nix
new file mode 100644
index 000000000000..0f5fdeb998aa
--- /dev/null
+++ b/pkgs/by-name/mo/mozhi/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+  unstableGitUpdater,
+}:
+buildGoModule {
+  pname = "mozhi";
+  version = "0-unstable-2025-04-14";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "aryak";
+    repo = "mozhi";
+    rev = "c2c14988c09e6c5fae5a8ac59c07a650f0997a5a";
+    hash = "sha256-xJw9BkdKlN1VToKyDlkW8UUZB94gzD9nclNciDmVIkk=";
+  };
+
+  vendorHash = "sha256-ptwP+ZuuzxRpIuNDoXnAML1KYEh9zTBcOs9YTI8z63A=";
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://codeberg.org/aryak/mozhi";
+    description = "Alternative-frontend for many translation engines, fork of SimplyTranslate";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.ryand56 ];
+    mainProgram = "mozhi";
+  };
+}
