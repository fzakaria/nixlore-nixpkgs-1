From: "Peter Lehmann" <36541313+peterablehmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seilfahrt: init at 1.0.2
Date: Thu, 25 Jan 2024 19:37:51 +0000
Message-ID: <283819.patch.de4366e87574@nixpkgs.nixlore.dev>
In-Reply-To: <283819@nixpkgs.nixlore.dev>
References: <283819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283819/commits/de4366e87574a7cafcf416ff7d4a1f07afcbc8a9
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seilfahrt/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/se/seilfahrt/package.nix

diff --git a/pkgs/by-name/se/seilfahrt/package.nix b/pkgs/by-name/se/seilfahrt/package.nix
new file mode 100644
index 000000000000..92819bafa25e
--- /dev/null
+++ b/pkgs/by-name/se/seilfahrt/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, pandoc
+}:
+
+buildGoModule rec {
+  pname = "seilfahrt";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "Nerdbergev";
+    repo = "seilfahrt";
+    rev = "v${version}";
+    hash = "sha256-2nbBG/LIx1JDUzxyASvM/5hAI2JbBRDuv8Jub+yTwdA=";
+  };
+
+  vendorHash = "sha256-JU77EFk8SWgZkN4DEtkKS2MsBH16my4j9X/NJC/r6mI=";
+
+  buildInputs = [ pandoc ];
+
+  meta = with lib; {
+    description = "Tool to create a wiki page from a HedgeDoc";
+    homepage = "https://github.com/Nerdbergev/seilfahrt";
+    changelog = "https://github.com/Nerdbergev/seilfahrt/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ xgwq ];
+    mainProgram = "seilfahrt";
+  };
+}
