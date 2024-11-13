From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] versitygw: init at 1.0.8
Date: Wed, 13 Nov 2024 05:27:57 +0000
Message-ID: <355588.patch.f9d6f6774557@nixpkgs.nixlore.dev>
In-Reply-To: <355588@nixpkgs.nixlore.dev>
References: <355588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355588/commits/f9d6f6774557503c3ad7ada48505be308185ffd7
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

versitygw: update to correct license

versitygw: update description

versitygw: update
---
 pkgs/by-name/ve/versitygw/package.nix | 35 +++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ve/versitygw/package.nix

diff --git a/pkgs/by-name/ve/versitygw/package.nix b/pkgs/by-name/ve/versitygw/package.nix
new file mode 100644
index 000000000000..40c8297ed57f
--- /dev/null
+++ b/pkgs/by-name/ve/versitygw/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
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
+  meta = {
+    description = "Versity S3 gateway, a high-performance S3 translation service";
+    homepage = "https://github.com/versity/versitygw";
+    changelog = "https://github.com/versity/versitygw/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "versitygw";
+  };
+}
