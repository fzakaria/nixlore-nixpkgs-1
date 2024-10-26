From: "DJE98" <dennis@eisermann.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fabric: init at 1.4.72
Date: Sat, 26 Oct 2024 12:38:21 +0000
Message-ID: <351426.patch.9627d3c10483@nixpkgs.nixlore.dev>
In-Reply-To: <351426@nixpkgs.nixlore.dev>
References: <351426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351426/commits/9627d3c1048303750713125798010459833142b0
X-GitHub-Login: DJE98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/llm/fabric-ai/default.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/tools/llm/fabric-ai/default.nix

diff --git a/pkgs/tools/llm/fabric-ai/default.nix b/pkgs/tools/llm/fabric-ai/default.nix
new file mode 100644
index 000000000000..838f681fffbb
--- /dev/null
+++ b/pkgs/tools/llm/fabric-ai/default.nix
@@ -0,0 +1,24 @@
+{ pkgs ? import <nixpkgs> {} }:
+
+pkgs.buildGoModule {
+  pname = "fabric-ai";
+  version = "1.4.72";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "danielmiessler";
+    repo = "fabric";
+    rev = "v1.4.72";
+    sha256 = "sha256-fPg7D7Ar543SjQ/f/HpyBbZx+sVcSbcHezUFY7q/iVs=";
+  };
+
+  vendorHash ="sha256-/nQj0T52xT3MGyM7hsPvvncXlZWjbjA2NBCisidgoWY=";
+
+  meta = with pkgs.lib; {
+    description = "An open-source framework for augmenting humans using AI";
+    homepage = "https://github.com/danielmiessler/fabric";
+    mainProgram = "fabric";
+    license = licenses.mit;
+    maintainers = [ "DJE98" ];
+  };
+}
+
