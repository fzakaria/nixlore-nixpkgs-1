From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pphack: init at 0.1.0
Date: Fri, 04 Jul 2025 22:37:46 +0000
Message-ID: <422542.patch.af419d854448@nixpkgs.nixlore.dev>
In-Reply-To: <422542@nixpkgs.nixlore.dev>
References: <422542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422542/commits/af419d854448588b290291c0417484bb057c45cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Client-Side Prototype Pollution Scanner

https://github.com/edoardottt/pphack
---
 pkgs/by-name/pp/pphack/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/pp/pphack/package.nix

diff --git a/pkgs/by-name/pp/pphack/package.nix b/pkgs/by-name/pp/pphack/package.nix
new file mode 100644
index 000000000000..d6ad3b3e9361
--- /dev/null
+++ b/pkgs/by-name/pp/pphack/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "pphack";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "edoardottt";
+    repo = "pphack";
+    tag = "v${version}";
+    hash = "sha256-SWMY+t8NzbUqAeLsqia5KAXXOjoMRMZVVa8YdTLcG5A=";
+  };
+
+  vendorHash = "sha256-smJp3GDo1KOrEjEJnxtyrlHmb/L70QqhDWjCZ4U1qJs=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Client-Side Prototype Pollution Scanner";
+    homepage = "https://github.com/edoardottt/pphack";
+    changelog = "https://github.com/edoardottt/pphack/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pphack";
+  };
+}
