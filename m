From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gollama: init at 1.27.17
Date: Tue, 12 Nov 2024 12:14:15 +0000
Message-ID: <355405.patch.33aec5e694ae@nixpkgs.nixlore.dev>
In-Reply-To: <355405@nixpkgs.nixlore.dev>
References: <355405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355405/commits/33aec5e694ae82c80e0b0e97e164ebf90006cf2e
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gollama: update repo and add versionCheckHook
---
 pkgs/by-name/go/gollama/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/go/gollama/package.nix

diff --git a/pkgs/by-name/go/gollama/package.nix b/pkgs/by-name/go/gollama/package.nix
new file mode 100644
index 000000000000..67fad55f1c01
--- /dev/null
+++ b/pkgs/by-name/go/gollama/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "gollama";
+  version = "1.27.17";
+
+  src = fetchFromGitHub {
+    owner = "sammcj";
+    repo = "gollama";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-/KemOJwVHdb2BJnV53EVvbuE+0s3WOj4kzcox8hRZ6w=";
+  };
+
+  vendorHash = "sha256-MbadjPW9Oq3lRVa+Qcq4GXaZnBL0n6qLh5I2hJ0XhaY=";
+
+  doCheck = false;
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
+  versionCheckProgramArg = [ "-v" ];
+
+  meta = {
+    description = "Go manage your Ollama models";
+    homepage = "https://github.com/sammcj/gollama";
+    changelog = "https://github.com/sammcj/gollama/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "gollama";
+  };
+}
