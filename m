From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goshs: init at 1.0.2
Date: Sun, 06 Apr 2025 14:32:26 +0000
Message-ID: <396568.patch.bca73ae4285b@nixpkgs.nixlore.dev>
In-Reply-To: <396568@nixpkgs.nixlore.dev>
References: <396568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396568/commits/bca73ae4285b508fd34c068931c75f0bbc90f78d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HTTP Server

https://github.com/patrickhener/goshs
---
 pkgs/by-name/go/goshs/package.nix | 38 +++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/go/goshs/package.nix

diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
new file mode 100644
index 000000000000..fe0934de1d3e
--- /dev/null
+++ b/pkgs/by-name/go/goshs/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "goshs";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "patrickhener";
+    repo = "goshs";
+    tag = "v${version}";
+    hash = "sha256-xq9BqWhUZfk4p5C6d5Eqh98bs0ZDTjpy5KnvhV/9Jew=";
+  };
+
+  vendorHash = "sha256-ECh0K3G6VAAJihqzzlWaEQclfXa0Wp/eFL16ABa7r+0=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "HTTP Server";
+    homepage = "https://github.com/patrickhener/goshs";
+    changelog = "https://github.com/patrickhener/goshs/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "goshs";
+  };
+}
