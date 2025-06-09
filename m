From: "Matteo Bongiovanni" <MatteoBongiovanni@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goplantuml: init at 1.6.2
Date: Mon, 09 Jun 2025 20:12:47 +0000
Message-ID: <415408.patch.016add8eff37@nixpkgs.nixlore.dev>
In-Reply-To: <415408@nixpkgs.nixlore.dev>
References: <415408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415408/commits/016add8eff37f86244f923d28dca2cb62b711745
X-GitHub-Login: matteobongio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goplantuml/package.nix | 27 ++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/go/goplantuml/package.nix

diff --git a/pkgs/by-name/go/goplantuml/package.nix b/pkgs/by-name/go/goplantuml/package.nix
new file mode 100644
index 000000000000..e901168a4a9d
--- /dev/null
+++ b/pkgs/by-name/go/goplantuml/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "goplantuml";
+  version = "1.6.2";
+  src = fetchFromGitHub {
+    owner = "jfeliu007";
+    repo = "goplantuml";
+    tag = "v${version}";
+    hash = "sha256-OnCAqws27e7WsXKmw0clH9Qek+6LNeu2UGD9sKaV4+I=";
+  };
+  vendorHash = null;
+  meta = {
+    changelog = "https://github.com/jfeliu007/goplantuml/releases/tag/v${version}";
+    description = "PlantUML Class Diagram Generator for golang projects";
+    homepage = "https://github.com/jfeliu007/goplantuml";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      matteobongio
+    ];
+    mainProgram = "goplantuml";
+  };
+
+}
