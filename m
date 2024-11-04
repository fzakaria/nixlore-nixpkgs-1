From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mailhog: move to by-name
Date: Mon, 04 Nov 2024 03:09:57 +0000
Message-ID: <353565.patch.aef019d8deae@nixpkgs.nixlore.dev>
In-Reply-To: <353565@nixpkgs.nixlore.dev>
References: <353565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353565/commits/aef019d8deaef578cc25155cc11c6aaf0dbe0c23
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailhog/package.nix   | 32 +++++++++++++++++++++++++++
 pkgs/servers/mail/mailhog/default.nix | 32 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/ma/mailhog/package.nix
 delete mode 100644 pkgs/servers/mail/mailhog/default.nix

diff --git a/pkgs/by-name/ma/mailhog/package.nix b/pkgs/by-name/ma/mailhog/package.nix
new file mode 100644
index 000000000000..02912fbb8a7d
--- /dev/null
+++ b/pkgs/by-name/ma/mailhog/package.nix
@@ -0,0 +1,32 @@
+{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
+
+buildGoModule rec {
+  pname = "MailHog";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "mailhog";
+    repo = "MailHog";
+    rev = "v${version}";
+    hash = "sha256-flxEp9iXLLm/FPP8udlnpbHQpGnqxAhgyOIUUJAJgog=";
+  };
+
+  postPatch = ''
+    go mod init github.com/mailhog/MailHog
+  '';
+
+  vendorHash = null;
+
+  ldflags = [ "-s" "-X main.version=${version}" ];
+
+  passthru.tests = { inherit (nixosTests) mailhog; };
+
+  meta = with lib; {
+    description = "Web and API based SMTP testing";
+    mainProgram = "MailHog";
+    homepage = "https://github.com/mailhog/MailHog";
+    changelog = "https://github.com/mailhog/MailHog/releases/tag/v${version}";
+    maintainers = with maintainers; [ disassembler jojosch ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/mail/mailhog/default.nix b/pkgs/servers/mail/mailhog/default.nix
deleted file mode 100644
index 02912fbb8a7d..000000000000
--- a/pkgs/servers/mail/mailhog/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
-
-buildGoModule rec {
-  pname = "MailHog";
-  version = "1.0.1";
-
-  src = fetchFromGitHub {
-    owner = "mailhog";
-    repo = "MailHog";
-    rev = "v${version}";
-    hash = "sha256-flxEp9iXLLm/FPP8udlnpbHQpGnqxAhgyOIUUJAJgog=";
-  };
-
-  postPatch = ''
-    go mod init github.com/mailhog/MailHog
-  '';
-
-  vendorHash = null;
-
-  ldflags = [ "-s" "-X main.version=${version}" ];
-
-  passthru.tests = { inherit (nixosTests) mailhog; };
-
-  meta = with lib; {
-    description = "Web and API based SMTP testing";
-    mainProgram = "MailHog";
-    homepage = "https://github.com/mailhog/MailHog";
-    changelog = "https://github.com/mailhog/MailHog/releases/tag/v${version}";
-    maintainers = with maintainers; [ disassembler jojosch ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3756a72b7c3f..3f9d4fe3b19c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9802,8 +9802,6 @@ with pkgs;
 
   maildrop = callPackage ../tools/networking/maildrop { };
 
-  mailhog = callPackage ../servers/mail/mailhog { };
-
   mailnag = callPackage ../applications/networking/mailreaders/mailnag {
     availablePlugins = {
       # More are listed here: https://github.com/pulb/mailnag/#desktop-integration
