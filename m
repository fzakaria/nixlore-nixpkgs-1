From: "Sam Willcocks" <sam@wlcx.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sendgmail: init at unstable 2025-03-06
Date: Sun, 06 Apr 2025 19:59:03 +0000
Message-ID: <396640.patch.77edb1333a0e@nixpkgs.nixlore.dev>
In-Reply-To: <396640@nixpkgs.nixlore.dev>
References: <396640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396640/commits/77edb1333a0ef6f395a7683f4596812b4a02aaa5
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sendgmail/package.nix | 31 +++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/se/sendgmail/package.nix

diff --git a/pkgs/by-name/se/sendgmail/package.nix b/pkgs/by-name/se/sendgmail/package.nix
new file mode 100644
index 000000000000..b735fd70c96c
--- /dev/null
+++ b/pkgs/by-name/se/sendgmail/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule {
+  pname = "sendgmail";
+  version = "0-unstable-2025-03-06";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "gmail-oauth2-tools";
+    rev = "85c6b4f07e637683cc5e0ec6a66ce8e4397a4b18";
+    hash = "sha256-bzbTU9SA4dJKtQVkqESvV5o3l3MY4Uy7HDqo7jI3dhM=";
+  };
+
+  sourceRoot = "source/go/sendgmail";
+
+  vendorHash = "sha256-0pjcO2Ati+mUSw614uEL3CatHSgbgDUfOBE8bWpjmcw=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Mimic sendmail with Gmail for git send-email";
+    homepage = "https://github.com/google/gmail-oauth2-tools/tree/master/go/sendgmail";
+    maintainers = [ lib.maintainers.samw ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+  };
+}
