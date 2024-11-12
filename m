From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] versitygw: init a 1.0.8
Date: Tue, 12 Nov 2024 12:46:50 +0000
Message-ID: <355413.patch.6c69ff0fec26@nixpkgs.nixlore.dev>
In-Reply-To: <355413@nixpkgs.nixlore.dev>
References: <355413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355413/commits/6c69ff0fec26ef50245a861be64751e9d143e6fd
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

versitygw: update hashes and version

versitygw:update description and add a versionCheckHook

versitygw: update
---
 pkgs/by-name/ve/versitygw/package.nix | 42 +++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ve/versitygw/package.nix

diff --git a/pkgs/by-name/ve/versitygw/package.nix b/pkgs/by-name/ve/versitygw/package.nix
new file mode 100644
index 000000000000..1d05a8e86b0e
--- /dev/null
+++ b/pkgs/by-name/ve/versitygw/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "versitygw";
+  version = "1.0.8";
+
+  src = fetchFromGitHub {
+    owner = "versity";
+    repo = "versitygw";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-hrGPHl8vfLsL1JMcaU+RAQj6CaBJKsW+Q2AGCbgYUSA=";
+  };
+
+  vendorHash = "sha256-zZufxxZZ5Lfr0vWcygXdiRK+bhUr/+MFk4ajJGz5TMI=";
+
+  doCheck = false; # Require access to online S3 services
+
+  ldFlags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeInputChecks = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = {
+    description = "Versity s3 gateway, a high-performance S3 translation service";
+    homepage = "https://github.com/versity/versitygw";
+    changelog = "https://github.com/versity/versitygw/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "versitygw";
+  };
+}
