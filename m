From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roave-backward-compatibility-check: init at 8.8.0
Date: Thu, 23 May 2024 07:55:42 +0000
Message-ID: <313907.patch.f70ed7a5cbc2@nixpkgs.nixlore.dev>
In-Reply-To: <313907@nixpkgs.nixlore.dev>
References: <313907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313907/commits/f70ed7a5cbc262decaeb0921f057309847b8c621
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ro/roave-backward-compatibility-check/package.nix

diff --git a/pkgs/by-name/ro/roave-backward-compatibility-check/package.nix b/pkgs/by-name/ro/roave-backward-compatibility-check/package.nix
new file mode 100644
index 000000000000..df06fe6a803e
--- /dev/null
+++ b/pkgs/by-name/ro/roave-backward-compatibility-check/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  php,
+  testers,
+  roave-backward-compatibility-check,
+}:
+
+php.buildComposerProject (finalAttrs: {
+  pname = "roave-backward-compatibility-check";
+  version = "8.8.0";
+
+  src = fetchFromGitHub {
+    owner = "Roave";
+    repo = "BackwardCompatibilityCheck";
+    rev = finalAttrs.version;
+    hash = "sha256-/9nJqZcuBLzgzDyoX4NHW9And7L/F+Bsm/gLzQS7QzE=";
+  };
+
+  vendorHash = "sha256-I8JZ4CBrrQmZ38QF9SPZtkPirCAxqSCeTUpMg59Mz7U=";
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = roave-backward-compatibility-check;
+      version = finalAttrs.version;
+    };
+  };
+
+  meta = {
+    changelog = "https://github.com/Roave/BackwardCompatibilityCheck/releases/tag/${finalAttrs.version}";
+    description = "A tool that can be used to verify BC breaks between two versions of a PHP library";
+    homepage = "https://github.com/Roave/BackwardCompatibilityCheck";
+    license = lib.licenses.mit;
+    mainProgram = "roave-backward-compatibility-check";
+    maintainers = lib.teams.php.members;
+  };
+})
